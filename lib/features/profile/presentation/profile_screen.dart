import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:ui';
import '../../family_group/domain/repositories/family_repository.dart';
import '../../family_group/presentation/screens/family_group_screen.dart';
import '../domain/entities/user_profile.dart';
import '../domain/repositories/profile_repository.dart'; // Assuming you pass this down

class ProfileScreen extends StatefulWidget {
  final ProfileRepository profileRepository;
  final FamilyRepository familyRepository; // Pass this from HomeScreen

  const ProfileScreen({
    Key? key,
    required this.profileRepository,
    required this.familyRepository,
  }) : super(key: key);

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
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Profile', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: FutureBuilder<UserProfile?>(
          future: _userProfileFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }
            if (snapshot.hasError) {
              return Center(
                child: Text(
                  'Error: ${snapshot.error}',
                  style: const TextStyle(color: Colors.white),
                ),
              );
            }
            if (snapshot.hasData) {
              final userProfile = snapshot.data!;
              return SafeArea(
                child: ListView(
                  padding: const EdgeInsets.all(16.0),
                  children: [
                    const SizedBox(height: 20),
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.white.withOpacity(0.2),
                      child: const Icon(
                        Icons.person,
                        size: 50,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      userProfile.name,
                      textAlign: TextAlign.center,
                      style: Theme.of(
                        context,
                      ).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      userProfile.email,
                      textAlign: TextAlign.center,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                    ),
                    const SizedBox(height: 30),
                    GlassmorphicInfoCard(
                      icon: Icons.email_outlined,
                      title: 'Email',
                      value: userProfile.email,
                    ),
                    GlassmorphicInfoCard(
                      icon: Icons.person_outline,
                      title: 'Name',
                      value: userProfile.name,
                    ),
                    GlassmorphicInfoCard(
                      icon: Icons.vpn_key_outlined,
                      title: 'User ID',
                      value: userProfile.uid,
                      isSensitive: true,
                    ),
                    const SizedBox(height: 16),
                    GlassmorphicButtonCard(
                      icon: Icons.family_restroom_outlined,
                      title: 'Manage Family Group',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => FamilyGroupScreen(
                                  repository: widget.familyRepository,
                                ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            } else {
              return const Center(
                child: Text(
                  'No profile data found.',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}

// Reusable Glassmorphic Info Card
class GlassmorphicInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final bool isSensitive;

  const GlassmorphicInfoCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.value,
    this.isSensitive = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8.0),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.3)),
          ),
          child: ListTile(
            leading: Icon(icon, color: Colors.white),
            title: Text(title, style: const TextStyle(color: Colors.white70)),
            subtitle: Text(
              isSensitive ? '●' * value.length : value,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Reusable Glassmorphic Button Card
class GlassmorphicButtonCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const GlassmorphicButtonCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8.0),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.3)),
          ),
          child: ListTile(
            leading: Icon(icon, color: Colors.white),
            title: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white70,
            ),
            onTap: onTap,
          ),
        ),
      ),
    );
  }
}
