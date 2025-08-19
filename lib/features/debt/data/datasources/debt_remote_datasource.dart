import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/debt_model.dart';

abstract class DebtRemoteDataSource {
  Stream<List<DebtModel>> getDebts();
  Future<void> addDebt(DebtModel debt, {File? documentFile});
}

class DebtRemoteDataSourceImpl implements DebtRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;
  final FirebaseStorage storage;

  DebtRemoteDataSourceImpl({
    required this.firestore,
    required this.auth,
    required this.storage,
  });

  @override
  Stream<List<DebtModel>> getDebts() {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    return firestore
        .collection('users')
        .doc(userId)
        .collection('debts')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => DebtModel.fromMap(doc.id, doc.data()))
                  .toList(),
        );
  }

  @override
  Future<void> addDebt(DebtModel debt, {File? documentFile}) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    String? documentUrl;
    if (documentFile != null) {
      final ref = storage.ref('debts/$userId/${debt.id}');
      final uploadTask = await ref.putFile(documentFile);
      documentUrl = await uploadTask.ref.getDownloadURL();
    }

    final debtToSave = debt.copyWith(documentUrl: documentUrl);

    await firestore
        .collection('users')
        .doc(userId)
        .collection('debts')
        .doc(debt.id)
        .set(debtToSave.toMap());
  }
}
