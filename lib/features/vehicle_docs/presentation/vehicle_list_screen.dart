import 'package:personal_vault/features/vehicle_docs/domain/entities/vehicle.dart';
import 'package:flutter/material.dart';
import 'package:personal_vault/features/vehicle_docs/presentation/widget/vehicle_glassmorphic_card.dart';

import '../domain/repositories/vehicle_repository.dart';
import 'add_edit_vehicle_screen.dart';

class VehicleListScreen extends StatelessWidget {
  final VehicleRepository repository;

  const VehicleListScreen({Key? key, required this.repository})
    : super(key: key);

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
                return VehicleGlassmorphicCard(vehicle: vehicles[index]);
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
              builder: (_) => AddEditVehicleScreen(repository: repository),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
