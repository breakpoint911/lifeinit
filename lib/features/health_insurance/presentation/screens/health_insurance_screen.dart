import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../../domain/entities/health_insurance_policy.dart';
import '../../data/repositories/health_insurance_repository_impl.dart';
import '../../data/datasources/health_insurance_remote_datasource.dart';
import '../../domain/repositories/health_insurance_repository.dart';
import '../widgets/glassmorphic_policy_card.dart';
import 'add_edit_health_policy_screen.dart';

class HealthInsuranceScreen extends StatefulWidget {
  const HealthInsuranceScreen({Key? key}) : super(key: key);

  @override
  _HealthInsuranceScreenState createState() => _HealthInsuranceScreenState();
}

class _HealthInsuranceScreenState extends State<HealthInsuranceScreen> {
  late final HealthInsuranceRepository _repository;

  @override
  void initState() {
    super.initState();
    // In a real app, use dependency injection (Provider, get_it)
    _repository = HealthInsuranceRepositoryImpl(
      HealthInsuranceRemoteDataSourceImpl(
        firestore: FirebaseFirestore.instance,
        auth: FirebaseAuth.instance,
        storage: FirebaseStorage.instance,
      ),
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
        scrolledUnderElevation: 0,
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
          stream: _repository.getPolicies(),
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
                return GlassmorphicPolicyCard(policy: policy);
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
              builder:
                  (_) => AddEditHealthPolicyScreen(repository: _repository),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
