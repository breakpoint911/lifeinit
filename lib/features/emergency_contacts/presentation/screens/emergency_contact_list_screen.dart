import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_contacts/flutter_contacts.dart'; // Updated package
import 'package:permission_handler/permission_handler.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/emergency_contact.dart';
import '../../data/repositories/emergency_contact_repository_impl.dart';
import '../../data/datasources/emergency_contact_remote_datasource.dart';
import '../../domain/repositories/emergency_contact_repository.dart';
import '../widgets/emergency_contact_card.dart';

class EmergencyContactListScreen extends StatefulWidget {
  const EmergencyContactListScreen({Key? key}) : super(key: key);

  @override
  _EmergencyContactListScreenState createState() =>
      _EmergencyContactListScreenState();
}

class _EmergencyContactListScreenState
    extends State<EmergencyContactListScreen> {
  late final EmergencyContactRepository _repository;

  @override
  void initState() {
    super.initState();
    _repository = EmergencyContactRepositoryImpl(
      EmergencyContactRemoteDataSourceImpl(
        firestore: FirebaseFirestore.instance,
        auth: FirebaseAuth.instance,
      ),
    );
  }

  Future<void> _pickContact() async {
    if (await FlutterContacts.requestPermission()) {
      try {
        final Contact? contact = await FlutterContacts.openExternalPick();
        if (contact != null) {
          final String name = contact.displayName;
          final String? phone =
              contact.phones.isNotEmpty ? contact.phones.first.number : null;

          if (phone != null) {
            // Show a dialog to add relationship
            final relationship = await _showRelationshipDialog();
            if (relationship != null && relationship.isNotEmpty) {
              final newContact = EmergencyContact(
                id: const Uuid().v4(),
                name: name,
                phoneNumber: phone,
                relationship: relationship,
              );
              await _repository.addContact(newContact);
            }
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Selected contact does not have a phone number.'),
              ),
            );
          }
        }
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to pick contact: $e')));
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Contacts permission is required.')),
      );
    }
  }

  Future<String?> _showRelationshipDialog() {
    TextEditingController controller = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Relationship'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "e.g., Spouse, Doctor, Parent",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(controller.text);
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Emergency Contacts'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFef4444), Color(0xFFf87171)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: StreamBuilder<List<EmergencyContact>>(
          stream: _repository.getContacts(),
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
                  'No contacts found. Add one!',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              );
            }
            final contacts = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.only(
                top: 120,
                left: 16,
                right: 16,
                bottom: 16,
              ),
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                return EmergencyContactCard(
                  contact: contacts[index],
                  onDelete: () => _repository.deleteContact(contacts[index].id),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _pickContact,
        child: const Icon(Icons.contact_phone_outlined),
        tooltip: 'Add from Contacts',
      ),
    );
  }
}
