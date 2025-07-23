import 'dart:io';

import '../entities/health_insurance_policy.dart';

abstract class HealthInsuranceRepository {
  Stream<List<HealthInsurancePolicy>> getHealthPolicies();
  Future<List<String>> getInsuranceProviders();
  Future<void> addHealthPolicy(HealthInsurancePolicy policy, File? file);
}
