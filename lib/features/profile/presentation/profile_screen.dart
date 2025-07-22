import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../domain/entities/user_profile.dart';
import '../domain/repositories/profile_repository.dart';

class ProfileScreen extends StatefulWidget {
  final ProfileRepository profileRepository;

  const ProfileScreen({Key? key, required this.profileRepository})
    : super(key: key);

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<UserProfile?>? _userProfileFuture;

  @override
  void initState() {
    super.initState();
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      _userProfileFuture = widget.profileRepository.getUserProfile(
        currentUser.uid,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: FutureBuilder<UserProfile?>(
        future: _userProfileFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            final userProfile = snapshot.data!;
            return ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                const SizedBox(height: 20),
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Theme.of(
                    context,
                  ).primaryColor.withOpacity(0.1),
                  child: Icon(
                    Icons.person,
                    size: 50,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  userProfile.name,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  userProfile.email,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 30),
                const Divider(),
                InfoCard(
                  icon: Icons.email_outlined,
                  title: 'Email',
                  value: userProfile.email,
                ),
                InfoCard(
                  icon: Icons.person_outline,
                  title: 'Name',
                  value: userProfile.name,
                ),
                InfoCard(
                  icon: Icons.vpn_key_outlined,
                  title: 'User ID',
                  value: userProfile.uid,
                  isSensitive: true,
                ),
              ],
            );
          } else {
            return const Center(child: Text('No profile data found.'));
          }
        },
      ),
    );
  }
}

// A new reusable widget for the profile screen
class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final bool isSensitive;

  const InfoCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.value,
    this.isSensitive = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).primaryColor),
        title: Text(title),
        subtitle: Text(
          isSensitive ? '●' * value.length : value,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
    );
  }
}
