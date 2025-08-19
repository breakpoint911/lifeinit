import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/entities/health_insurance_policy.dart';
import '../models/health_insurance_provider_model.dart';

abstract class HealthInsuranceRemoteDataSource {
  Stream<List<HealthInsurancePolicy>> getHealthPolicies();
  Future<List<String>> getInsuranceProviders();
  Future<void> addHealthPolicy(HealthInsurancePolicy policy, File? file);
  Future<List<HealthInsuranceProviderModel>> getProviders();
}

class HealthInsuranceRemoteDataSourceImpl
    implements HealthInsuranceRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseStorage storage;
  final FirebaseAuth auth;

  HealthInsuranceRemoteDataSourceImpl({
    required this.firestore,
    required this.storage,
    required this.auth,
  });

  @override
  Stream<List<HealthInsurancePolicy>> getHealthPolicies() {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');
    return firestore
        .collection('users')
        .doc(userId)
        .collection('health_policies')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => HealthInsurancePolicy.fromFirestore(doc))
                  .toList(),
        );
  }

  @override
  Future<List<String>> getInsuranceProviders() async {
    // In a real app, this would be a separate collection.
    // For now, we simulate fetching them.
    await Future.delayed(const Duration(seconds: 1));
    return ['Star Health', 'HDFC Ergo', 'ICICI Lombard', 'Bajaj Allianz'];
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
  Future<void> addHealthPolicy(HealthInsurancePolicy policy, File? file) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');
    String? documentUrl;
    if (file != null) {
      final ref = storage.ref('health_policies/$userId/${policy.id}');
      await ref.putFile(file);
      documentUrl = await ref.getDownloadURL();
    }
    final policyWithUrl = HealthInsurancePolicy(
      id: policy.id,
      providerName: policy.providerName,
      policyNumber: policy.policyNumber,
      expiryDate: policy.expiryDate,
      sumInsured: policy.sumInsured,
      documentUrl: documentUrl,
    );
    await firestore
        .collection('users')
        .doc(userId)
        .collection('health_policies')
        .doc(policy.id)
        .set(policyWithUrl.toFirestore());
  }
}
