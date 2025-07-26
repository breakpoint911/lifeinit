import 'package:personal_vault/features/life_insurance/domain/entities/life_insurance_policy.dart';
import 'package:personal_vault/features/life_insurance/presentation/widgets/life_glassmorphic_policy_card.dart';
import 'package:personal_vault/features/life_insurance/presentation/screens/add_edit_life_policy_screen.dart';
import 'package:flutter/material.dart';

import '../../domain/repositories/life_insurance_repository.dart';

class LifeInsuranceScreen extends StatelessWidget {
  final LifeInsuranceRepository repository;

  const LifeInsuranceScreen({Key? key, required this.repository})
    : super(key: key);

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
                return LifeGlassmorphicPolicyCard(policy: policies[index]);
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddEditLifePolicyScreen(repository: repository),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
