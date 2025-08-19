import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class DeletionService {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;
  final FirebaseStorage _storage;

  DeletionService({
    required FirebaseFirestore firestore,
    required FirebaseAuth auth,
    required FirebaseStorage storage,
  }) : _firestore = firestore,
       _auth = auth,
       _storage = storage;

  Future<void> deleteItem({
    required String collectionName,
    required String documentId,
    List<String?> fileUrls = const [],
  }) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    // 1. Delete the document from Firestore
    await _firestore
        .collection('users')
        .doc(userId)
        .collection(collectionName)
        .doc(documentId)
        .delete();

    // 2. Delete all associated files from Firebase Storage
    for (final url in fileUrls) {
      if (url != null && url.isNotEmpty) {
        try {
          await _storage.refFromURL(url).delete();
        } catch (e) {
          // It's safe to ignore errors here, as the file might not exist.
          // In a production app, you might want to log this for monitoring.
          print(
            "Could not delete file from storage (it may have already been deleted): $e",
          );
        }
      }
    }
  }
}
