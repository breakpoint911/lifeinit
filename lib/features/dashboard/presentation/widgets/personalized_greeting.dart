import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../profile/domain/entities/user_profile.dart';
import '../../../profile/domain/repositories/profile_repository.dart';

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
