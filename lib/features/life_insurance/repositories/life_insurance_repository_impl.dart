import 'dart:io';
import '../data/datasources/life_insurance_remote_datasource.dart';
import '../data/models/life_insurance_policy_model.dart';
import '../domain/entities/life_insurance_policy.dart';
import '../domain/repositories/life_insurance_repository.dart';

class LifeInsuranceRepositoryImpl implements LifeInsuranceRepository {
  final LifeInsuranceRemoteDataSource remoteDataSource;

  LifeInsuranceRepositoryImpl(this.remoteDataSource);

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
}
