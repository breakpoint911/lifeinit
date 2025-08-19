import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../profile/providers/user_profile_provider.dart';
import '../../../shared/presentation/widgets/deletable_card.dart';
import '../../../subscription/presentation/screens/upgrade_screen.dart';
import '../../domain/entities/medical_report.dart';
import '../../domain/repositories/medical_record_repository.dart';
import 'add_edit_medical_record_screen.dart';
import 'medical_record_glassmorphic_card.dart';

class MedicalRecordListScreen extends StatelessWidget {
  final MedicalRecordRepository repository;
  const MedicalRecordListScreen({Key? key, required this.repository})
    : super(key: key);

  void _handleAddMedicalRecord(
    BuildContext context,
    List<MedicalRecord> currentRecords,
  ) {
    final userProfileProvider = Provider.of<UserProfileProvider>(
      context,
      listen: false,
    );

    if (!userProfileProvider.isPro && currentRecords.length >= 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const UpgradeScreen()),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AddEditMedicalRecordScreen(repository: repository),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Medical Records'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0284c7), Color(0xFF22d3ee)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: StreamBuilder<List<MedicalRecord>>(
          stream: repository.getMedicalRecords(),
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
                  'No medical records found. Add one!',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              );
            }
            final records = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.only(
                top: 120,
                left: 16,
                right: 16,
                bottom: 16,
              ),
              itemCount: records.length,
              itemBuilder: (context, index) {
                final record = records[index];
                // Use the new reusable DeletableCard widget
                return DeletableCard(
                  itemKey: record.id,
                  confirmationTitle: 'Delete Medical Record?',
                  onDelete: () => repository.deleteMedicalRecord(record),
                  child: MedicalRecordGlassmorphicCard(record: record),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: StreamBuilder<List<MedicalRecord>>(
        stream: repository.getMedicalRecords(),
        builder: (context, snapshot) {
          return FloatingActionButton(
            onPressed:
                () => _handleAddMedicalRecord(context, snapshot.data ?? []),
            child: const Icon(Icons.add),
          );
        },
      ),
    );
  }
}
