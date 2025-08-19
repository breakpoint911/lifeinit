import 'package:personal_vault/features/life_insurance/domain/entities/life_insurance_policy.dart';
import 'package:personal_vault/features/life_insurance/presentation/widgets/life_glassmorphic_policy_card.dart';
import 'package:personal_vault/features/life_insurance/presentation/screens/add_edit_life_policy_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../profile/providers/user_profile_provider.dart';
import '../../../shared/presentation/widgets/deletable_card.dart';
import '../../../subscription/presentation/screens/upgrade_screen.dart';
import '../../domain/repositories/life_insurance_repository.dart';

class LifeInsuranceScreen extends StatelessWidget {
  final LifeInsuranceRepository repository;

  const LifeInsuranceScreen({Key? key, required this.repository})
    : super(key: key);

  void _handleAddPolicy(
    BuildContext context,
    List<LifeInsurancePolicy> currentPolicies,
  ) {
    // 1. Get the UserProfileProvider
    final userProfileProvider = Provider.of<UserProfileProvider>(
      context,
      listen: false,
    );

    // 2. Check the subscription status and item count
    if (!userProfileProvider.isPro && currentPolicies.length >= 2) {
      // If user is on free plan and has 2 or more items, show upgrade screen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const UpgradeScreen()),
      );
    } else {
      // Otherwise, allow them to add a new item
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AddEditLifePolicyScreen(repository: repository),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Life & Term Insurance'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0072ff), Color(0xFF00c6ff)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: StreamBuilder<List<LifeInsurancePolicy>>(
          stream: repository.getPolicies(),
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
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(
                child: Text(
                  'No policies found. Add one!',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              );
            }
            final policies = snapshot.data!;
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
                // Use the new reusable DeletableCard widget
                return DeletableCard(
                  itemKey: policy.id,
                  confirmationTitle: 'Delete Policy?',
                  onDelete:
                      () => repository.deletePolicy(
                        policy.id,
                        policy.documentUrl,
                      ),
                  child: LifeGlassmorphicPolicyCard(policy: policy),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: StreamBuilder<List<LifeInsurancePolicy>>(
        stream: repository.getPolicies(),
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
