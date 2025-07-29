import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/important_note_model.dart';

abstract class ImportantNoteRemoteDataSource {
  Stream<List<ImportantNoteModel>> getNotes();
  Future<void> addOrUpdateNote(ImportantNoteModel note);
  Future<void> deleteNote(String id);
}

class ImportantNoteRemoteDataSourceImpl
    implements ImportantNoteRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  ImportantNoteRemoteDataSourceImpl({
    required this.firestore,
    required this.auth,
  });

  @override
  Stream<List<ImportantNoteModel>> getNotes() {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    return firestore
        .collection('users')
        .doc(userId)
        .collection('important_notes')
        .orderBy('lastUpdated', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => ImportantNoteModel.fromMap(doc.id, doc.data()))
                  .toList(),
        );
  }

  @override
  Future<void> addOrUpdateNote(ImportantNoteModel note) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    await firestore
        .collection('users')
        .doc(userId)
        .collection('important_notes')
        .doc(note.id)
        .set(note.toMap());
  }

  @override
  Future<void> deleteNote(String id) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    await firestore
        .collection('users')
        .doc(userId)
        .collection('important_notes')
        .doc(id)
        .delete();
  }
}
