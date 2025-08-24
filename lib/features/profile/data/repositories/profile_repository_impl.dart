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
      name: user.name ?? 'New User',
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

  @override
  Stream<UserProfile?> watchUserProfile(String uid) {
    return remoteDataSource.watchUserProfile(uid);
  }
}
