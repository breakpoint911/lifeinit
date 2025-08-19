import '../domain/entities/subscription_product.dart';

abstract class SubscriptionRepository {
  Future<List<SubscriptionProduct>> getAvailableSubscriptions();
  Future<bool> purchaseSubscription(SubscriptionProduct product);
  Stream<bool> get purchaseStream;
  Future<void> initialize();
}
