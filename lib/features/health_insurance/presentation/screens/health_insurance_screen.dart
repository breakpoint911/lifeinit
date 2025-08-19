import 'package:firebase_auth/firebase_auth.dart';
import 'package:personal_vault/features/health_insurance/domain/entities/health_insurance_policy.dart';
import 'package:personal_vault/features/health_insurance/presentation/widgets/glassmorphic_policy_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../profile/domain/repositories/profile_repository.dart';
import '../../../profile/providers/user_profile_provider.dart';
import '../../../shared/presentation/widgets/deletable_card.dart';
import '../../../subscription/presentation/screens/upgrade_screen.dart';
import '../../domain/repositories/health_insurance_repository.dart';
import 'add_edit_health_policy_screen.dart';

class HealthInsuranceScreen extends StatelessWidget {
  final HealthInsuranceRepository repository;
  final ProfileRepository profileRepository;

  const HealthInsuranceScreen({
    Key? key,
    required this.repository,
    required this.profileRepository,
  }) : super(key: key);

  void _handleAddPolicy(
    BuildContext context,
    List<HealthInsurancePolicy> currentPolicies,
  ) {
    final userProfileProvider = Provider.of<UserProfileProvider>(
      context,
      listen: false,
    );

    if (!userProfileProvider.isPro && currentPolicies.length >= 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const UpgradeScreen()),
      );
    } else {
      // CORRECTED: Navigate to the screen as a new page instead of a bottom sheet
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AddEditHealthPolicyScreen(repository: repository),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Health Insurance'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.purpleAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: StreamBuilder<List<HealthInsurancePolicy>>(
          stream: repository.getHealthPolicies(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }
            final policies = snapshot.data ?? [];
            if (policies.isEmpty) {
              return const Center(
                child: Text(
                  'No policies found. Add one!',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.only(
                top: 120,
                left: 16,
                right: 16,
                bottom: 16,
              ),
              itemCount: policies.length,
              itemBuilder: (context, index) {
                final policy = policies[index];
                return DeletableCard(
                  itemKey: policy.id,
                  onDelete:
                      () => repository.deletePolicy(
                        policy.id,
                        policy.documentUrl,
                      ),
                  child: GlassmorphicPolicyCard(policy: policy),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: StreamBuilder<List<HealthInsurancePolicy>>(
        stream: repository.getHealthPolicies(),
        builder: (context, snapshot) {
          return FloatingActionButton(
            onPressed: () => _handleAddPolicy(context, snapshot.data ?? []),
            child: const Icon(Icons.add),
          );
        },
      ),
    );
  }
}
