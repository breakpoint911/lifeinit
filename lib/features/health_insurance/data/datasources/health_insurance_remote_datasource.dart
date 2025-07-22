import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../models/health_insurance_policy_model.dart';
import '../models/health_insurance_provider_model.dart';

abstract class HealthInsuranceRemoteDataSource {
  Stream<List<HealthInsurancePolicyModel>> getPolicies();
  Future<List<HealthInsuranceProviderModel>> getProviders();
  Future<String> uploadPolicyDocument(File file, String policyId);
  Future<void> addPolicy(HealthInsurancePolicyModel policy);
}

class HealthInsuranceRemoteDataSourceImpl
    implements HealthInsuranceRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;
  final FirebaseStorage storage;

  HealthInsuranceRemoteDataSourceImpl({
    required this.firestore,
    required this.auth,
    required this.storage,
  });

  @override
  Stream<List<HealthInsurancePolicyModel>> getPolicies() {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    return firestore
        .collection('users')
        .doc(userId)
        .collection('health_insurance_policies')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map(
                    (doc) =>
                        HealthInsurancePolicyModel.fromMap(doc.id, doc.data()),
                  )
                  .toList(),
        );
  }

  @override
  Future<List<HealthInsuranceProviderModel>> getProviders() async {
    // In a real app, this would be a separate collection.
    // For this example, we'll return a hardcoded list.
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    return [
      HealthInsuranceProviderModel(id: 'star', name: 'Star Health'),
      HealthInsuranceProviderModel(id: 'hdfc', name: 'HDFC Ergo'),
      HealthInsuranceProviderModel(id: 'icici', name: 'ICICI Lombard'),
      HealthInsuranceProviderModel(id: 'bajaj', name: 'Bajaj Allianz'),
    ];
  }

  @override
  Future<String> uploadPolicyDocument(File file, String policyId) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    final ref = storage.ref('health_insurance/$userId/$policyId.pdf');
    final uploadTask = await ref.putFile(file);
    return await uploadTask.ref.getDownloadURL();
  }

  @override
  Future<void> addPolicy(HealthInsurancePolicyModel policy) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    await firestore
        .collection('users')
        .doc(userId)
        .collection('health_insurance_policies')
        .doc(policy.id)
        .set(policy.toMap());
  }
}
