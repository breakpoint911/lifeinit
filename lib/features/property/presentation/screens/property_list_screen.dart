import 'package:personal_vault/features/property/domain/entities/property.dart';
import 'package:personal_vault/features/property/presentation/screens/add_edit_property_screen.dart';
import 'package:flutter/material.dart';
import 'package:personal_vault/features/property/presentation/screens/property_glassmorphic_card.dart';
import 'package:provider/provider.dart';
import 'dart:ui';
import '../../../profile/providers/user_profile_provider.dart';
import '../../../shared/presentation/widgets/deletable_card.dart';
import '../../../subscription/presentation/screens/upgrade_screen.dart';
import '../../domain/repositories/property_repository.dart';

class PropertyListScreen extends StatelessWidget {
  final PropertyRepository repository;
  const PropertyListScreen({Key? key, required this.repository})
    : super(key: key);

  void _handleAddProperty(
    BuildContext context,
    List<Property> currentProperties,
  ) {
    final userProfileProvider = Provider.of<UserProfileProvider>(
      context,
      listen: false,
    );

    if (!userProfileProvider.isPro && currentProperties.length >= 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const UpgradeScreen()),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AddEditPropertyScreen(repository: repository),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Properties'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF434343), Color(0xFF000000)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: StreamBuilder<List<Property>>(
          stream: repository.getProperties(),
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
                  'No properties found. Add one!',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              );
            }
            final properties = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.only(
                top: 120,
                left: 16,
                right: 16,
                bottom: 16,
              ),
              itemCount: properties.length,
              itemBuilder: (context, index) {
                final property = properties[index];
                // Use the new reusable DeletableCard widget
                return DeletableCard(
                  itemKey: property.id,
                  confirmationTitle: 'Delete Property?',
                  onDelete: () => repository.deleteProperty(property),
                  child: PropertyGlassmorphicCard(property: property),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: StreamBuilder<List<Property>>(
        stream: repository.getProperties(),
        builder: (context, snapshot) {
          return FloatingActionButton(
            onPressed: () => _handleAddProperty(context, snapshot.data ?? []),
            child: const Icon(Icons.add),
          );
        },
      ),
    );
  }
}
