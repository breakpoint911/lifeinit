import 'dart:io';

import '../../domain/data/models/property_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

abstract class PropertyRemoteDataSource {
  Stream<List<PropertyModel>> getProperties();
  Future<void> addProperty(
    PropertyModel property, {
    File? saleDeedFile,
    File? taxReceiptFile,
    File? insuranceFile,
  });
}

class PropertyRemoteDataSourceImpl implements PropertyRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;
  final FirebaseStorage storage;

  PropertyRemoteDataSourceImpl({
    required this.firestore,
    required this.auth,
    required this.storage,
  });

  @override
  Stream<List<PropertyModel>> getProperties() {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    return firestore
        .collection('users')
        .doc(userId)
        .collection('properties')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => PropertyModel.fromMap(doc.id, doc.data()))
                  .toList(),
        );
  }

  Future<String?> _uploadFile(
    File file,
    String userId,
    String propertyId,
    String docType,
  ) async {
    final ref = storage.ref('properties/$userId/$propertyId/$docType');
    final uploadTask = await ref.putFile(file);
    return await uploadTask.ref.getDownloadURL();
  }

  @override
  Future<void> addProperty(
    PropertyModel property, {
    File? saleDeedFile,
    File? taxReceiptFile,
    File? insuranceFile,
  }) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    String? saleDeedUrl, taxReceiptUrl, insuranceUrl;

    if (saleDeedFile != null) {
      saleDeedUrl = await _uploadFile(
        saleDeedFile,
        userId,
        property.id,
        'sale_deed',
      );
    }
    if (taxReceiptFile != null) {
      taxReceiptUrl = await _uploadFile(
        taxReceiptFile,
        userId,
        property.id,
        'tax_receipt',
      );
    }
    if (insuranceFile != null) {
      insuranceUrl = await _uploadFile(
        insuranceFile,
        userId,
        property.id,
        'home_insurance',
      );
    }

    final propertyToSave = property.copyWith(
      saleDeedUrl: saleDeedUrl,
      propertyTaxReceiptUrl: taxReceiptUrl,
      homeInsuranceUrl: insuranceUrl,
    );

    await firestore
        .collection('users')
        .doc(userId)
        .collection('properties')
        .doc(property.id)
        .set(propertyToSave.toMap());
  }
}
