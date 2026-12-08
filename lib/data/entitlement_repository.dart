import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum ProStatus { free, pending, pro }

enum PurchaseUpdate { purchased, pending, canceled, failed }

class BillingUnavailable implements Exception {}

class EntitlementRepository {
  EntitlementRepository(this._billing, this._play, this._prefs);

  static const productId = 'pro_lifetime';
  static const _owned = 'pro_owned';

  final InAppPurchase _billing;
  final InAppPurchaseAndroidPlatformAddition _play;
  final SharedPreferences _prefs;
  ProductDetails? _details;
  var _updates = 0;

  bool get cachedPro => _prefs.getBool(_owned) ?? false;

  /// What Play reports for a purchase started in or out of the app.
  Stream<PurchaseUpdate> get updates => _billing.purchaseStream
      .expand((purchases) => purchases)
      .where((p) => p.productID == productId || _noProduct(p))
      .asyncExpand((p) async* {
        switch (p.status) {
          case PurchaseStatus.purchased || PurchaseStatus.restored:
            _updates++;
            await _prefs.setBool(_owned, true);
            yield PurchaseUpdate.purchased;
            await _acknowledge(p);
          case PurchaseStatus.pending:
            _updates++;
            yield PurchaseUpdate.pending;
          case PurchaseStatus.canceled:
            yield PurchaseUpdate.canceled;
          case PurchaseStatus.error:
            yield PurchaseUpdate.failed;
        }
      });

  /// Throws [BillingUnavailable] without Play billing, such as with no Play
  /// Store or no Google account.
  Future<String> price() async => (await _product()).price;

  /// True once the Play sheet opened; what happens next comes through updates.
  Future<bool> buy() async => _billing.buyNonConsumable(
    purchaseParam: PurchaseParam(productDetails: await _product()),
  );

  /// What Play holds now, kept for the next launch; null when Play could not
  /// answer, which leaves the kept value alone.
  Future<ProStatus?> owned() async {
    final before = _updates;
    // A purchase update that arrives meanwhile is newer than this answer.
    bool stale() => _updates != before;
    final QueryPurchaseDetailsResponse response;
    try {
      response = await _play.queryPastPurchases();
    } catch (_) {
      return null;
    }
    if (response.error != null || stale()) return null;
    final ours = response.pastPurchases.where((p) => p.productID == productId);
    final bought = ours.where((p) => p.status == PurchaseStatus.purchased);
    await _prefs.setBool(_owned, bought.isNotEmpty);
    for (final purchase in bought) {
      await _acknowledge(purchase);
    }
    if (stale()) return null;
    if (bought.isNotEmpty) return ProStatus.pro;
    return ours.any((p) => p.status == PurchaseStatus.pending)
        ? ProStatus.pending
        : ProStatus.free;
  }

  /// A cancel or an error reaches the app with no product; Play's bare "ok"
  /// with no purchase must not unlock.
  static bool _noProduct(PurchaseDetails p) =>
      p.productID.isEmpty &&
      (p.status == PurchaseStatus.canceled || p.status == PurchaseStatus.error);

  Future<ProductDetails> _product() async {
    if (_details case final details?) return details;
    if (!await _billing.isAvailable()) throw BillingUnavailable();
    final response = await _billing.queryProductDetails({productId});
    final details = response.productDetails.where((d) => d.id == productId);
    if (details.isEmpty) {
      throw StateError('$productId: ${response.error?.message ?? 'not found'}');
    }
    return _details = details.first;
  }

  /// Play refunds a purchase left unacknowledged for three days, so every read
  /// tries again.
  Future<void> _acknowledge(PurchaseDetails purchase) async {
    if (!purchase.pendingCompletePurchase) return;
    try {
      await _billing.completePurchase(purchase);
    } catch (_) {}
  }
}
