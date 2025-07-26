import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../model/personal_id_model.dart';

abstract class PersonalIdRemoteDataSource {
  Stream<List<PersonalIdModel>> getPersonalIds();
  Future<void> addPersonalId(PersonalIdModel personalId, File document);
}

class PersonalIdRemoteDataSourceImpl implements PersonalIdRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;
  final FirebaseStorage storage;

  PersonalIdRemoteDataSourceImpl({
    required this.firestore,
    required this.auth,
    required this.storage,
  });

  @override
  Stream<List<PersonalIdModel>> getPersonalIds() {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    return firestore
        .collection('users')
        .doc(userId)
        .collection('personal_ids')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => PersonalIdModel.fromMap(doc.id, doc.data()))
                  .toList(),
        );
  }

  @override
  Future<void> addPersonalId(PersonalIdModel personalId, File document) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    final fileExtension = document.path.split('.').last;
    final fileName = '${personalId.id}.$fileExtension';
    final ref = storage.ref('personal_ids/$userId/$fileName');
    final uploadTask = await ref.putFile(document);
    final documentUrl = await uploadTask.ref.getDownloadURL();

    final idToSave = personalId.copyWith(
      documentUrl: documentUrl,
      fileName: fileName,
    );

    await firestore
        .collection('users')
        .doc(userId)
        .collection('personal_ids')
        .doc(personalId.id)
        .set(idToSave.toMap());
  }
}
