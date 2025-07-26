import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/medical_record_model.dart';

abstract class MedicalRecordRemoteDataSource {
  Stream<List<MedicalRecordModel>> getMedicalRecords();
  Future<void> addMedicalRecord(MedicalRecordModel record, File? document);
}

class MedicalRecordRemoteDataSourceImpl
    implements MedicalRecordRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;
  final FirebaseStorage storage;

  MedicalRecordRemoteDataSourceImpl({
    required this.firestore,
    required this.auth,
    required this.storage,
  });

  @override
  Stream<List<MedicalRecordModel>> getMedicalRecords() {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    return firestore
        .collection('users')
        .doc(userId)
        .collection('medical_records')
        .orderBy('recordDate', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => MedicalRecordModel.fromMap(doc.id, doc.data()))
                  .toList(),
        );
  }

  @override
  Future<void> addMedicalRecord(
    MedicalRecordModel record,
    File? document,
  ) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    String? documentUrl;
    if (document != null) {
      final fileExtension = document.path.split('.').last;
      final ref = storage.ref(
        'medical_records/$userId/${record.id}.$fileExtension',
      );
      final uploadTask = await ref.putFile(document);
      documentUrl = await uploadTask.ref.getDownloadURL();
    }

    final recordToSave = record.copyWith(documentUrl: documentUrl);

    await firestore
        .collection('users')
        .doc(userId)
        .collection('medical_records')
        .doc(record.id)
        .set(recordToSave.toMap());
  }
}
