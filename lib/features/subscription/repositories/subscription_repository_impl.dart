import 'package:personal_vault/features/subscription/repositories/subscription_repository.dart';

import '../domain/entities/subscription_product.dart';
import '../services/subscription_service.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SubscriptionService _subscriptionService;

  SubscriptionRepositoryImpl(this._subscriptionService);

  @override
  Future<List<SubscriptionProduct>> getAvailableSubscriptions() =>
      _subscriptionService.getAvailableSubscriptions();

  @override
  Future<bool> purchaseSubscription(SubscriptionProduct product) =>
      _subscriptionService.purchaseSubscription(product);

  @override
  Stream<bool> get purchaseStream => _subscriptionService.purchaseStream;

  @override
  Future<void> initialize() => _subscriptionService.initialize();
}
