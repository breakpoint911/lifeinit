import 'dart:io';
import '../../domain/entities/health_insurance_policy.dart';
import '../../domain/entities/health_insurance_provider.dart';
import '../../domain/repositories/health_insurance_repository.dart';
import '../datasources/health_insurance_remote_datasource.dart';
import '../models/health_insurance_policy_model.dart';

class HealthInsuranceRepositoryImpl implements HealthInsuranceRepository {
  final HealthInsuranceRemoteDataSource remoteDataSource;

  HealthInsuranceRepositoryImpl(this.remoteDataSource);

  @override
  Stream<List<HealthInsurancePolicy>> getPolicies() =>
      remoteDataSource.getPolicies();

  @override
  Future<List<HealthInsuranceProvider>> getProviders() =>
      remoteDataSource.getProviders();

  @override
  Future<String> uploadPolicyDocument(File file, String policyId) =>
      remoteDataSource.uploadPolicyDocument(file, policyId);

  @override
  Future<void> addPolicy(HealthInsurancePolicy policy) {
    final policyModel = HealthInsurancePolicyModel(
      id: policy.id,
      providerName: policy.providerName,
      policyNumber: policy.policyNumber,
      expiryDate: policy.expiryDate,
      sumInsured: policy.sumInsured,
      documentUrl: policy.documentUrl,
    );
    return remoteDataSource.addPolicy(policyModel);
  }
}
