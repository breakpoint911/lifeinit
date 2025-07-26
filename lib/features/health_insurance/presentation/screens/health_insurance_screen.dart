import 'package:personal_vault/features/health_insurance/domain/entities/health_insurance_policy.dart';
import 'package:personal_vault/features/health_insurance/presentation/widgets/glassmorphic_policy_card.dart';
import 'package:flutter/material.dart';

import '../../domain/repositories/health_insurance_repository.dart';
import 'add_edit_health_policy_screen.dart';

class HealthInsuranceScreen extends StatelessWidget {
  final HealthInsuranceRepository repository;
  const HealthInsuranceScreen({Key? key, required this.repository})
    : super(key: key);

  void _showAddPolicyForm(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddPolicyForm(repository: repository),
    );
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
                return GlassmorphicPolicyCard(policy: policies[index]);
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddPolicyForm(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
