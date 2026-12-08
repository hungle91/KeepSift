import 'dart:async';

import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';

GooglePlayPurchaseDetails playPurchase({
  String product = 'pro_lifetime',
  PurchaseStateWrapper state = PurchaseStateWrapper.purchased,
  bool acknowledged = false,
}) => GooglePlayPurchaseDetails.fromPurchase(
  PurchaseWrapper(
    orderId: 'order',
    packageName: 'com.xocami.keepsift',
    purchaseTime: 0,
    purchaseToken: 'token',
    signature: '',
    products: [product],
    isAutoRenewing: false,
    originalJson: '{}',
    isAcknowledged: acknowledged,
    purchaseState: state,
  ),
).single;

/// What Play sends back with no purchase attached, such as a cancel.
PurchaseDetails playResult(PurchaseStatus status) => PurchaseDetails(
  productID: '',
  verificationData: PurchaseVerificationData(
    localVerificationData: '',
    serverVerificationData: '',
    source: 'google_play',
  ),
  transactionDate: null,
  status: status,
);

/// Play Billing as the purchase flow sees it.
class FakeBilling implements InAppPurchase {
  bool available = true;

  /// Null: the product is found at [price].
  ProductDetailsResponse? products;
  String price = r'$4.99';

  /// What starting the purchase sheet returns.
  bool launches = true;
  final bought = <String>[];

  bool acknowledgeFails = false;
  final acknowledged = <PurchaseDetails>[];

  final _updates = StreamController<List<PurchaseDetails>>.broadcast();

  void send(List<PurchaseDetails> purchases) => _updates.add(purchases);

  @override
  Stream<List<PurchaseDetails>> get purchaseStream => _updates.stream;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<ProductDetailsResponse> queryProductDetails(Set<String> ids) async =>
      products ??
      ProductDetailsResponse(
        productDetails: [
          for (final id in ids)
            ProductDetails(
              id: id,
              title: 'KeepSift Pro',
              description: '',
              price: price,
              rawPrice: 4.99,
              currencyCode: 'USD',
            ),
        ],
        notFoundIDs: const [],
      );

  @override
  Future<bool> buyNonConsumable({required PurchaseParam purchaseParam}) async {
    bought.add(purchaseParam.productDetails.id);
    return launches;
  }

  @override
  Future<void> completePurchase(PurchaseDetails purchase) async {
    if (acknowledgeFails) throw StateError('offline');
    acknowledged.add(purchase);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The purchases Play holds for this account.
class FakePlayPurchases implements InAppPurchaseAndroidPlatformAddition {
  var past = <GooglePlayPurchaseDetails>[];
  IAPError? error;

  /// Runs while the query is out, before it answers.
  Future<void> Function()? during;

  @override
  Future<QueryPurchaseDetailsResponse> queryPastPurchases({
    String? applicationUserName,
  }) async {
    await during?.call();
    return QueryPurchaseDetailsResponse(
      pastPurchases: error == null ? past : const [],
      error: error,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
