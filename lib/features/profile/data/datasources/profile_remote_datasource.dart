import '../models/user_profile_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class ProfileRemoteDataSource {
  Future<void> createUserProfile(UserProfileModel userProfile);
  Future<UserProfileModel?> getUserProfile(String uid);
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
}
