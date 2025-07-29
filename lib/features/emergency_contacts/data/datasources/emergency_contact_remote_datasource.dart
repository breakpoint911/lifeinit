import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/emergency_contact_model.dart';

abstract class EmergencyContactRemoteDataSource {
  Stream<List<EmergencyContactModel>> getContacts();
  Future<void> addContact(EmergencyContactModel contact);
  Future<void> deleteContact(String id);
}

class EmergencyContactRemoteDataSourceImpl
    implements EmergencyContactRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  EmergencyContactRemoteDataSourceImpl({
    required this.firestore,
    required this.auth,
  });

  @override
  Stream<List<EmergencyContactModel>> getContacts() {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    return firestore
        .collection('users')
        .doc(userId)
        .collection('emergency_contacts')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map(
                    (doc) => EmergencyContactModel.fromMap(doc.id, doc.data()),
                  )
                  .toList(),
        );
  }

  @override
  Future<void> addContact(EmergencyContactModel contact) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    await firestore
        .collection('users')
        .doc(userId)
        .collection('emergency_contacts')
        .doc(contact.id)
        .set(contact.toMap());
  }

  @override
  Future<void> deleteContact(String id) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    await firestore
        .collection('users')
        .doc(userId)
        .collection('emergency_contacts')
        .doc(id)
        .delete();
  }
}
