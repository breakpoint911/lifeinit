import 'dart:io';
import '../entities/life_insurance_policy.dart';

abstract class LifeInsuranceRepository {
  Stream<List<LifeInsurancePolicy>> getPolicies();
  Future<void> addPolicy(LifeInsurancePolicy policy, File? document);
  Future<void> deletePolicy(String policyId, String? documentUrl);
}
