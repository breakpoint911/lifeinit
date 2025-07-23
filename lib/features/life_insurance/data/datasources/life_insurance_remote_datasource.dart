import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../models/life_insurance_policy_model.dart';

abstract class LifeInsuranceRemoteDataSource {
  Stream<List<LifeInsurancePolicyModel>> getPolicies();
  Future<void> addPolicy(LifeInsurancePolicyModel policy, File? document);
}

class LifeInsuranceRemoteDataSourceImpl
    implements LifeInsuranceRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;
  final FirebaseStorage storage;

  LifeInsuranceRemoteDataSourceImpl({
    required this.firestore,
    required this.auth,
    required this.storage,
  });

  @override
  Stream<List<LifeInsurancePolicyModel>> getPolicies() {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    return firestore
        .collection('users')
        .doc(userId)
        .collection('life_insurance_policies')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map(
                    (doc) =>
                        LifeInsurancePolicyModel.fromMap(doc.id, doc.data()),
                  )
                  .toList(),
        );
  }

  @override
  Future<void> addPolicy(
    LifeInsurancePolicyModel policy,
    File? document,
  ) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    String? documentUrl;
    if (document != null) {
      final ref = storage.ref('life_insurance/$userId/${policy.id}.pdf');
      final uploadTask = await ref.putFile(document);
      documentUrl = await uploadTask.ref.getDownloadURL();
    }

    final policyToSave = policy.copyWith(documentUrl: documentUrl);

    await firestore
        .collection('users')
        .doc(userId)
        .collection('life_insurance_policies')
        .doc(policy.id)
        .set(policyToSave.toMap());
  }
}
