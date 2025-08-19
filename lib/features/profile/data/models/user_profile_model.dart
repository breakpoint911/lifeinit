import '../../domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  UserProfileModel({
    required String uid,
    required String name,
    required String email,
    required String subscriptionTier,
  }) : super(
         uid: uid,
         name: name,
         email: email,
         subscriptionTier: subscriptionTier,
       );

  factory UserProfileModel.fromMap(Map<String, dynamic> map) {
    return UserProfileModel(
      uid: map['uid'],
      name: map['name'],
      email: map['email'],
      subscriptionTier:
          map['subscriptionTier'] ?? 'free', // Default to 'free' if not present
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'subscriptionTier': subscriptionTier,
    };
  }
}
