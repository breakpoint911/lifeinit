import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:provider/provider.dart';
import '../../../profile/providers/user_profile_provider.dart';
import '../../../shared/presentation/widgets/deletable_card.dart';
import '../../../subscription/presentation/screens/upgrade_screen.dart';
import '../../data/datasource/personal_id_remote_datasource.dart';
import '../../data/repository/personal_id_repository_impl.dart';
import '../../domain/entities/personal_id.dart';
import '../../domain/repositories/personal_id_repository.dart';
import '../widgets/personal_id_glassmorphic_card.dart';
import 'add_edit_personal_id_screen.dart';

class PersonalIdListScreen extends StatelessWidget {
  final PersonalIdRepository repository;
  const PersonalIdListScreen({Key? key, required this.repository})
    : super(key: key);

  void _handleAddPersonalId(BuildContext context, List<PersonalId> currentIds) {
    final userProfileProvider = Provider.of<UserProfileProvider>(
      context,
      listen: false,
    );

    if (!userProfileProvider.isPro && currentIds.length >= 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const UpgradeScreen()),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AddEditPersonalIdScreen(repository: repository),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Personal IDs'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF10b981), Color(0xFF34d399)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: StreamBuilder<List<PersonalId>>(
          stream: repository.getPersonalIds(),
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
                  'No IDs found. Add one!',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              );
            }
            final ids = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.only(
                top: 120,
                left: 16,
                right: 16,
                bottom: 16,
              ),
              itemCount: ids.length,
              itemBuilder: (context, index) {
                final personalId = ids[index];
                return DeletableCard(
                  itemKey: personalId.id,
                  confirmationTitle: 'Delete ID?',
                  onDelete: () => repository.deletePersonalId(personalId),
                  child: PersonalIdGlassmorphicCard(personalId: personalId),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: StreamBuilder<List<PersonalId>>(
        stream: repository.getPersonalIds(),
        builder: (context, snapshot) {
          return FloatingActionButton(
            onPressed: () => _handleAddPersonalId(context, snapshot.data ?? []),
            child: const Icon(Icons.add),
          );
        },
      ),
    );
  }
}
