import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../../data/datasource/personal_id_remote_datasource.dart';
import '../../data/repository/personal_id_repository_impl.dart';
import '../../domain/entities/personal_id.dart';
import '../../domain/repositories/personal_id_repository.dart';
import '../widgets/personal_id_glassmorphic_card.dart';
import 'add_edit_personal_id_screen.dart';

class PersonalIdListScreen extends StatefulWidget {
  final PersonalIdRepository repository;

  const PersonalIdListScreen({Key? key, required this.repository})
    : super(key: key);
  @override
  _PersonalIdListScreenState createState() => _PersonalIdListScreenState();
}

class _PersonalIdListScreenState extends State<PersonalIdListScreen> {
  late final PersonalIdRepository _repository;

  @override
  void initState() {
    super.initState();
    _repository = PersonalIdRepositoryImpl(
      PersonalIdRemoteDataSourceImpl(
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
          stream: _repository.getPersonalIds(),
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
                return PersonalIdGlassmorphicCard(personalId: ids[index]);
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
              builder: (_) => AddEditPersonalIdScreen(repository: _repository),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
