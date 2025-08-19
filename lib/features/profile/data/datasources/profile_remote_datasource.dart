import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<void> createUserProfile(UserProfileModel userProfile);
  Future<UserProfileModel?> getUserProfile(String uid);
  Stream<UserProfileModel?> watchUserProfile(String uid); // New method
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final FirebaseFirestore _firestore;

  ProfileRemoteDataSourceImpl(this._firestore);

  @override
  Future<void> createUserProfile(UserProfileModel userProfile) async {
    await _firestore
        .collection('users')
        .doc(userProfile.uid)
        .set(userProfile.toMap());
  }

  @override
  Future<UserProfileModel?> getUserProfile(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (doc.exists) {
      return UserProfileModel.fromMap(doc.data()!);
    }
    return null;
  }

  @override
  Stream<UserProfileModel?> watchUserProfile(String uid) {
    return _firestore.collection('users').doc(uid).snapshots().map((snapshot) {
      if (snapshot.exists) {
        return UserProfileModel.fromMap(snapshot.data()!);
      }
      return null;
    });
  }
}
