// This is the User object from the authentication feature
import '../../../authentication/domain/entities/user.dart';
// This is the UserProfile object from the profile feature
import '../entities/user_profile.dart';

abstract class ProfileRepository {
  // This method takes the 'User' object we just created during registration
  Future<void> createUserProfile(User user);

  // This method returns the 'UserProfile' object we get from the database
  Future<UserProfile?> getUserProfile(String uid);
}
