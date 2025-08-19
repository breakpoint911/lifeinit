import '../../../authentication/domain/entities/user.dart';
import '../entities/user_profile.dart';

abstract class ProfileRepository {
  Future<void> createUserProfile(User user);
  Future<UserProfile?> getUserProfile(String uid);
  Stream<UserProfile?> watchUserProfile(
    String uid,
  ); // New method to listen for changes
}
