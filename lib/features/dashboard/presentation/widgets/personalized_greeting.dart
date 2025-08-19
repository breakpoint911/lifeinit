import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../profile/domain/entities/user_profile.dart';
import '../../../profile/domain/repositories/profile_repository.dart';

<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../profile/providers/user_profile_provider.dart';

class PersonalizedGreeting extends StatelessWidget {
  const PersonalizedGreeting({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Use a Consumer to listen for changes in the UserProfileProvider
    return Consumer<UserProfileProvider>(
      builder: (context, provider, child) {
        final userName = provider.userProfile?.name ?? "User";
=======
class PersonalizedGreeting extends StatelessWidget {
  final ProfileRepository repository;
  const PersonalizedGreeting({Key? key, required this.repository})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return const SizedBox.shrink();

    return StreamBuilder<UserProfile?>(
      stream: repository.watchUserProfile(user.uid),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return const SizedBox(
            height: 60,
            child: Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),
          );
        }

        final userName = snapshot.data?.name ?? "User";

>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, $userName!',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Welcome to your Life Vault.',
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 16,
              ),
            ),
          ],
        );
      },
    );
  }
}
