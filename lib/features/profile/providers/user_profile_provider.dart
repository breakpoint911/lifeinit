import 'package:flutter/material.dart';
import '../domain/entities/user_profile.dart';
import '../domain/repositories/profile_repository.dart';

class UserProfileProvider with ChangeNotifier {
  UserProfile? _userProfile;
  final ProfileRepository _profileRepository;

  UserProfileProvider(this._profileRepository);

  UserProfile? get userProfile => _userProfile;

  bool get isPro => _userProfile?.subscriptionTier == 'pro';

  Future<void> fetchUserProfile(String uid) async {
    _userProfile = await _profileRepository.getUserProfile(uid);
    notifyListeners(); // Notify all listening widgets that the data has changed
  }

  void clearUserProfile() {
    _userProfile = null;
    notifyListeners();
  }
}
