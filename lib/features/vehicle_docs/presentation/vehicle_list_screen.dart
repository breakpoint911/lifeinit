import 'package:personal_vault/features/vehicle_docs/domain/entities/vehicle.dart';
import 'package:flutter/material.dart';
import 'package:personal_vault/features/vehicle_docs/presentation/widget/vehicle_glassmorphic_card.dart';
import 'package:provider/provider.dart';

import '../../profile/providers/user_profile_provider.dart';
import '../../shared/presentation/widgets/deletable_card.dart';
import '../../subscription/presentation/screens/upgrade_screen.dart';
import '../domain/repositories/vehicle_repository.dart';
import 'add_edit_vehicle_screen.dart';

class VehicleListScreen extends StatelessWidget {
  final VehicleRepository repository;

  const VehicleListScreen({Key? key, required this.repository})
    : super(key: key);

  void _handleAddVehicle(BuildContext context, List<Vehicle> currentVehicles) {
    final userProfileProvider = Provider.of<UserProfileProvider>(
      context,
      listen: false,
    );

    if (!userProfileProvider.isPro && currentVehicles.length >= 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const UpgradeScreen()),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AddEditVehicleScreen(repository: repository),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Vehicle Documents'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFf472b6), Color(0xFFf9a8d4)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: StreamBuilder<List<Vehicle>>(
          stream: repository.getVehicles(),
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
                  'No vehicles found. Add one!',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              );
            }
            final vehicles = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.only(
                top: 120,
                left: 16,
                right: 16,
                bottom: 16,
              ),
              itemCount: vehicles.length,
              itemBuilder: (context, index) {
                final vehicle = vehicles[index];
                // Use the new reusable DeletableCard widget
                return DeletableCard(
                  itemKey: vehicle.id,
                  confirmationTitle: 'Delete Vehicle?',
                  onDelete: () => repository.deleteVehicle(vehicle),
                  child: VehicleGlassmorphicCard(vehicle: vehicle),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: StreamBuilder<List<Vehicle>>(
        stream: repository.getVehicles(),
        builder: (context, snapshot) {
          return FloatingActionButton(
            onPressed: () => _handleAddVehicle(context, snapshot.data ?? []),
            child: const Icon(Icons.add),
          );
        },
      ),
    );
  }
}
