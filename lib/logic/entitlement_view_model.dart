import 'dart:async';

import 'package:flutter/widgets.dart';

import '../data/entitlement_repository.dart';
import 'analytics.dart';

enum PriceState { loading, ready, unavailable, failed }

/// Of "Restore purchase", not of restoring from the trash.
enum RestoreResult { restored, notFound, failed }

/// Pro (SYSTEM_DESIGN D7, §7.6): kept from the last launch, then checked with
/// Play on launch and whenever the app comes back.
class EntitlementViewModel extends ChangeNotifier {
  EntitlementViewModel(this._repository, [this._analytics])
    : status = _repository.cachedPro ? ProStatus.pro : ProStatus.free {
    _updates = _repository.updates.listen(_onUpdate);
    _lifecycle = AppLifecycleListener(onResume: refresh);
  }

  final EntitlementRepository _repository;
  final Analytics? _analytics;
  late final StreamSubscription<PurchaseUpdate> _updates;
  late final AppLifecycleListener _lifecycle;
  var _disposed = false;

  ProStatus status;
  bool get isPro => status == ProStatus.pro;

  PriceState priceState = PriceState.loading;

  /// Formatted by Play in the user's currency.
  String? price;

  /// The last purchase failed for a reason other than a cancel.
  bool buyFailed = false;

  /// Null when Play could not answer.
  Future<ProStatus?> refresh() async {
    final owned = await _repository.owned();
    if (owned != null) _set(owned);
    return owned;
  }

  Future<void> loadPrice() async {
    priceState = PriceState.loading;
    _notify();
    try {
      price = await _repository.price();
      priceState = PriceState.ready;
    } on BillingUnavailable {
      priceState = PriceState.unavailable;
    } catch (_) {
      priceState = PriceState.failed;
    }
    _notify();
  }

  Future<void> buy() async {
    buyFailed = false;
    _notify();
    bool opened;
    try {
      opened = await _repository.buy();
    } catch (_) {
      opened = false;
    }
    if (!opened) await _failed();
  }

  Future<RestoreResult> restorePurchase() async => switch (await refresh()) {
    null => RestoreResult.failed,
    ProStatus.pro => RestoreResult.restored,
    _ => RestoreResult.notFound,
  };

  void _onUpdate(PurchaseUpdate update) {
    switch (update) {
      case PurchaseUpdate.purchased:
        if (!isPro) _analytics?.purchaseSuccess();
        _set(ProStatus.pro);
      case PurchaseUpdate.pending:
        _set(ProStatus.pending);
      case PurchaseUpdate.canceled:
        break;
      case PurchaseUpdate.failed:
        unawaited(_failed());
    }
  }

  /// Play also fails a purchase of what the account already holds.
  Future<void> _failed() async {
    if (await refresh() == ProStatus.pro) return;
    buyFailed = true;
    _notify();
  }

  void _set(ProStatus next) {
    if (next == status) return;
    status = next;
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _updates.cancel();
    _lifecycle.dispose();
    super.dispose();
  }
}
