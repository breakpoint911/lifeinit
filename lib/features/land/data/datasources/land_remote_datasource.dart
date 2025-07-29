import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/land_model.dart';

abstract class LandRemoteDataSource {
  Stream<List<LandModel>> getLands();
  Future<void> addLand(
    LandModel land, {
    File? saleDeedFile,
    File? taxReceiptFile,
    File? surveySketchFile,
    File? ecFile,
  });
}

class LandRemoteDataSourceImpl implements LandRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;
  final FirebaseStorage storage;

  LandRemoteDataSourceImpl({
    required this.firestore,
    required this.auth,
    required this.storage,
  });

  @override
  Stream<List<LandModel>> getLands() {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    return firestore
        .collection('users')
        .doc(userId)
        .collection('lands')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => LandModel.fromMap(doc.id, doc.data()))
                  .toList(),
        );
  }

  Future<String?> _uploadFile(
    File file,
    String userId,
    String landId,
    String docType,
  ) async {
    final ref = storage.ref('lands/$userId/$landId/$docType');
    final uploadTask = await ref.putFile(file);
    return await uploadTask.ref.getDownloadURL();
  }

  @override
  Future<void> addLand(
    LandModel land, {
    File? saleDeedFile,
    File? taxReceiptFile,
    File? surveySketchFile,
    File? ecFile,
  }) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    String? saleDeedUrl, taxReceiptUrl, surveySketchUrl, ecUrl;

    if (saleDeedFile != null) {
      saleDeedUrl = await _uploadFile(
        saleDeedFile,
        userId,
        land.id,
        'sale_deed',
      );
    }
    if (taxReceiptFile != null) {
      taxReceiptUrl = await _uploadFile(
        taxReceiptFile,
        userId,
        land.id,
        'tax_receipt',
      );
    }
    if (surveySketchFile != null) {
      surveySketchUrl = await _uploadFile(
        surveySketchFile,
        userId,
        land.id,
        'survey_sketch',
      );
    }
    if (ecFile != null) {
      ecUrl = await _uploadFile(ecFile, userId, land.id, 'ec');
    }

    final landToSave = land.copyWith(
      saleDeedUrl: saleDeedUrl,
      landTaxReceiptUrl: taxReceiptUrl,
      surveySketchUrl: surveySketchUrl,
      ecUrl: ecUrl,
    );

    await firestore
        .collection('users')
        .doc(userId)
        .collection('lands')
        .doc(land.id)
        .set(landToSave.toMap());
  }
}
