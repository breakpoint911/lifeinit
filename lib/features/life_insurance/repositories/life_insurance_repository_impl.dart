import 'dart:io';
import '../../notification/services/notification_service.dart';
import '../../shared/services/deletion_service.dart';
import '../data/datasources/life_insurance_remote_datasource.dart';
import '../data/models/life_insurance_policy_model.dart';
import '../domain/entities/life_insurance_policy.dart';
import '../domain/repositories/life_insurance_repository.dart';

class LifeInsuranceRepositoryImpl implements LifeInsuranceRepository {
  final LifeInsuranceRemoteDataSource remoteDataSource;
  final DeletionService deletionService; // Add the service as a dependency
  final NotificationService _notificationService = NotificationService();

  LifeInsuranceRepositoryImpl({
    required this.remoteDataSource,
    required this.deletionService, // Require it in the constructor
  });
  @override
  Stream<List<LifeInsurancePolicy>> getPolicies() =>
      remoteDataSource.getPolicies();

  @override
  Future<void> addPolicy(LifeInsurancePolicy policy, File? document) {
    final policyModel = LifeInsurancePolicyModel(
      id: policy.id,
      providerName: policy.providerName,
      policyNumber: policy.policyNumber,
      policyType: policy.policyType,
      sumAssured: policy.sumAssured,
      nominee: policy.nominee,
      expiryDate: policy.expiryDate,
      documentUrl: policy.documentUrl,
    );
    return remoteDataSource.addPolicy(policyModel, document);
  }

  @override
  Future<void> deletePolicy(String policyId, String? documentUrl) async {
    // Use the new generic cancellation function
    await _notificationService.cancelAllScheduledRemindersForItem(policyId);
    // Use the generic service to perform the deletion
    return deletionService.deleteItem(
      collectionName: 'life_insurance_policies',
      documentId: policyId,
      fileUrls: [documentUrl],
    );
  }
}
