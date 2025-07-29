import 'package:flutter/material.dart';
import '../../domain/entities/land.dart';
import '../../domain/repositories/land_repositories.dart';
import 'add_edit_land_screen.dart';
import 'land_glassomorphic_card.dart';

class LandListScreen extends StatefulWidget {
  final LandRepository repository;
  const LandListScreen({Key? key, required this.repository}) : super(key: key);

  @override
  _LandListScreenState createState() => _LandListScreenState();
}

class _LandListScreenState extends State<LandListScreen> {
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
          stream: widget.repository.getLands(),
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
                  'No land details found. Add some!',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              );
            }
            final lands = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.only(
                top: 120,
                left: 16,
                right: 16,
                bottom: 16,
              ),
              itemCount: lands.length,
              itemBuilder: (context, index) {
                return LandGlassmorphicCard(land: lands[index]);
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
              builder: (_) => AddEditLandScreen(repository: widget.repository),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
