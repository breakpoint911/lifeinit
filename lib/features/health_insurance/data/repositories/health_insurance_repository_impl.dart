import 'dart:io';
import '../../domain/entities/health_insurance_policy.dart';
import '../../domain/repositories/health_insurance_repository.dart';
import '../datasources/health_insurance_remote_datasource.dart';

class HealthInsuranceRepositoryImpl implements HealthInsuranceRepository {
  final HealthInsuranceRemoteDataSource remoteDataSource;
  HealthInsuranceRepositoryImpl(this.remoteDataSource);

  @override
  Stream<List<HealthInsurancePolicy>> getHealthPolicies() =>
      remoteDataSource.getHealthPolicies();

  @override
  Future<List<String>> getInsuranceProviders() =>
      remoteDataSource.getInsuranceProviders();

  @override
  Future<void> addHealthPolicy(HealthInsurancePolicy policy, File? file) =>
      remoteDataSource.addHealthPolicy(policy, file);
}
