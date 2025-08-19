import 'dart:io';
import '../entities/health_insurance_policy.dart';
import '../entities/health_insurance_provider.dart';

abstract class HealthInsuranceRepository {
  Stream<List<HealthInsurancePolicy>> getHealthPolicies();
  Future<void> addHealthPolicy(HealthInsurancePolicy policy, File? file);
  Future<void> deletePolicy(String policyId, String? documentUrl);
  // Added the missing method
  Future<List<HealthInsuranceProvider>> getProviders();
}
