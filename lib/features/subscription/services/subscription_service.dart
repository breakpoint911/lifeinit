import 'dart:async';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../domain/entities/subscription_product.dart';

class SubscriptionService {
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> _subscription;
  final StreamController<bool> _purchaseController =
      StreamController<bool>.broadcast();

  Stream<bool> get purchaseStream => _purchaseController.stream;

  Future<void> initialize() async {
    final bool available = await _inAppPurchase.isAvailable();
    if (!available) {
      // The store is not available
      return;
    }
    _subscription = _inAppPurchase.purchaseStream.listen(
      (purchaseDetailsList) {
        _listenToPurchaseUpdated(purchaseDetailsList);
      },
      onDone: () {
        _subscription.cancel();
      },
      onError: (error) {
        // handle error here.
      },
    );
  }

  void _listenToPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) {
    for (var purchaseDetails in purchaseDetailsList) {
      if (purchaseDetails.status == PurchaseStatus.pending) {
        // Handle pending purchases
      } else {
        if (purchaseDetails.status == PurchaseStatus.error) {
          _purchaseController.add(false);
        } else if (purchaseDetails.status == PurchaseStatus.purchased ||
            purchaseDetails.status == PurchaseStatus.restored) {
          _purchaseController.add(true);
        }
        if (purchaseDetails.pendingCompletePurchase) {
          _inAppPurchase.completePurchase(purchaseDetails);
        }
      }
    }
  }

  Future<List<SubscriptionProduct>> getAvailableSubscriptions() async {
    const Set<String> _kIds = <String>{
      'lifeinit_pro_yearly',
      'lifeinit_pro_monthly',
    };
    final ProductDetailsResponse response = await _inAppPurchase
        .queryProductDetails(_kIds);
    if (response.notFoundIDs.isNotEmpty) {
      // Handle the error
    }
    List<SubscriptionProduct> products =
        response.productDetails
            .map(
              (productDetails) => SubscriptionProduct(
                id: productDetails.id,
                title: productDetails.title,
                description: productDetails.description,
                price: productDetails.price,
              ),
            )
            .toList();
    return products;
  }

  Future<bool> purchaseSubscription(SubscriptionProduct product) async {
    final ProductDetailsResponse response = await _inAppPurchase
        .queryProductDetails({product.id});
    if (response.productDetails.isEmpty) {
      // Product not found
      return false;
    }
    final PurchaseParam purchaseParam = PurchaseParam(
      productDetails: response.productDetails.first,
    );
    await _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
    return true; // The actual result will be handled by the purchase stream
  }

  void dispose() {
    _subscription.cancel();
    _purchaseController.close();
  }
}
