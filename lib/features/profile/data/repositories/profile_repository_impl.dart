import '../../../authentication/domain/entities/user.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';
import '../models/user_profile_model.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> createUserProfile(User user) async {
    final userProfileModel = UserProfileModel(
      uid: user.uid,
<<<<<<< HEAD
      name: user.name ?? 'New User',
=======
      name: user.name ?? 'New User', // Provide a default name
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
      email: user.email ?? '',
      subscriptionTier: 'free',
    );
    await remoteDataSource.createUserProfile(userProfileModel);
  }

  @override
  Future<UserProfile?> getUserProfile(String uid) async {
    return await remoteDataSource.getUserProfile(uid);
  }

  @override
  Stream<UserProfile?> watchUserProfile(String uid) {
    return remoteDataSource.watchUserProfile(uid);
  }
}
