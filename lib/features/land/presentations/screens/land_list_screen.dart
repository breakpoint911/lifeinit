import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../profile/providers/user_profile_provider.dart';
import '../../../shared/presentation/widgets/deletable_card.dart';
import '../../../subscription/presentation/screens/upgrade_screen.dart';
import '../../domain/entities/land.dart';
import '../../domain/repositories/land_repositories.dart';
import 'add_edit_land_screen.dart';
import 'land_glassomorphic_card.dart';

class LandListScreen extends StatelessWidget {
  final LandRepository repository;

  const LandListScreen({Key? key, required this.repository}) : super(key: key);

  void _handleAddLand(BuildContext context, List<Land> currentLands) {
    final userProfileProvider = Provider.of<UserProfileProvider>(
      context,
      listen: false,
    );

    if (!userProfileProvider.isPro && currentLands.length >= 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const UpgradeScreen()),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AddEditLandScreen(repository: repository),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Land Details'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF22c55e), Color(0xFF84cc16)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: StreamBuilder<List<Land>>(
          stream: repository.getLands(),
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
            final lands = snapshot.data ?? [];
            if (lands.isEmpty) {
              return const Center(
                child: Text(
                  'No land details found. Add some!',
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
              itemCount: lands.length,
              itemBuilder: (context, index) {
                final land = lands[index];
                return DeletableCard(
                  itemKey: land.id,
                  onDelete: () => repository.deleteLand(land),
                  child: LandGlassmorphicCard(land: land),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: StreamBuilder<List<Land>>(
        stream: repository.getLands(),
        builder: (context, snapshot) {
          return FloatingActionButton(
            onPressed: () => _handleAddLand(context, snapshot.data ?? []),
            child: const Icon(Icons.add),
          );
        },
      ),
    );
  }
}
