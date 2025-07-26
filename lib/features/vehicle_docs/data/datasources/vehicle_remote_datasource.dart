import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/vehicle_model.dart';

abstract class VehicleRemoteDataSource {
  Stream<List<VehicleModel>> getVehicles();
  Future<void> addVehicle(
    VehicleModel vehicle, {
    File? rcFile,
    File? insuranceFile,
    File? pucFile,
  });
}

class VehicleRemoteDataSourceImpl implements VehicleRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;
  final FirebaseStorage storage;

  VehicleRemoteDataSourceImpl({
    required this.firestore,
    required this.auth,
    required this.storage,
  });

  @override
  Stream<List<VehicleModel>> getVehicles() {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    return firestore
        .collection('users')
        .doc(userId)
        .collection('vehicles')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => VehicleModel.fromMap(doc.id, doc.data()))
                  .toList(),
        );
  }

  Future<String?> _uploadFile(
    File file,
    String userId,
    String vehicleId,
    String docType,
  ) async {
    final ref = storage.ref('vehicles/$userId/$vehicleId/$docType.pdf');
    final uploadTask = await ref.putFile(file);
    return await uploadTask.ref.getDownloadURL();
  }

  @override
  Future<void> addVehicle(
    VehicleModel vehicle, {
    File? rcFile,
    File? insuranceFile,
    File? pucFile,
  }) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    String? rcUrl, insuranceUrl, pucUrl;

    if (rcFile != null) {
      rcUrl = await _uploadFile(rcFile, userId, vehicle.id, 'rc');
    }
    if (insuranceFile != null) {
      insuranceUrl = await _uploadFile(
        insuranceFile,
        userId,
        vehicle.id,
        'insurance',
      );
    }
    if (pucFile != null) {
      pucUrl = await _uploadFile(pucFile, userId, vehicle.id, 'puc');
    }

    final vehicleToSave = vehicle.copyWith(
      rcDocumentUrl: rcUrl,
      insuranceDocumentUrl: insuranceUrl,
      pucDocumentUrl: pucUrl,
    );

    await firestore
        .collection('users')
        .doc(userId)
        .collection('vehicles')
        .doc(vehicle.id)
        .set(vehicleToSave.toMap());
  }
}
