import 'dart:io';
import '../entities/health_insurance_policy.dart';
import '../entities/health_insurance_provider.dart';

abstract class HealthInsuranceRepository {
  Stream<List<HealthInsurancePolicy>> getPolicies();
  Future<List<HealthInsuranceProvider>> getProviders();
  Future<String> uploadPolicyDocument(File file, String policyId);
  Future<void> addPolicy(HealthInsurancePolicy policy);
}
