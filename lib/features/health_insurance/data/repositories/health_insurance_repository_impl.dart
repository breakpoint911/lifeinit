import 'dart:io';
import '../../../notification/services/notification_service.dart';
import '../../../shared/services/deletion_service.dart';
import '../../domain/entities/health_insurance_policy.dart';
import '../../domain/entities/health_insurance_provider.dart';
import '../../domain/repositories/health_insurance_repository.dart';
import '../datasources/health_insurance_remote_datasource.dart';

class HealthInsuranceRepositoryImpl implements HealthInsuranceRepository {
  final HealthInsuranceRemoteDataSource remoteDataSource;
  final DeletionService deletionService; // Add the service as a dependency
  final NotificationService _notificationService = NotificationService();

  // Corrected: The constructor now uses named parameters as required.
  HealthInsuranceRepositoryImpl({
    required this.remoteDataSource,
    required this.deletionService,
  });

  @override
  Stream<List<HealthInsurancePolicy>> getHealthPolicies() =>
      remoteDataSource.getHealthPolicies();

  @override
  Future<List<String>> getInsuranceProviders() =>
      remoteDataSource.getInsuranceProviders();

  @override
  Future<void> addHealthPolicy(HealthInsurancePolicy policy, File? file) =>
      remoteDataSource.addHealthPolicy(policy, file);

  @override
  Future<void> deletePolicy(String policyId, String? documentUrl) async {
    // Use the new generic cancellation function
    await _notificationService.cancelAllScheduledRemindersForItem(policyId);
    // Use the generic service to perform the deletion
    return deletionService.deleteItem(
      collectionName: 'health_policies',
      documentId: policyId,
      fileUrls: [documentUrl], // Pass the file URL in a list
    );
  }

  Future<List<HealthInsuranceProvider>> getProviders() =>
      remoteDataSource.getProviders();
}
