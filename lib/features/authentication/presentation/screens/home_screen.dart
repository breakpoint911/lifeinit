import 'package:flutter/material.dart';
import 'dart:ui';
import '../../../profile/presentation/profile_screen.dart';
import '../../../vehicle_docs/presentation/vehicle_list_screen.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../profile/domain/repositories/profile_repository.dart';
import '../../../health_insurance/presentation/screens/health_insurance_screen.dart';
import '../../../health_insurance/domain/repositories/health_insurance_repository.dart';
import '../../../life_insurance/presentation/screens/life_insurance_screen.dart';
import '../../../life_insurance/domain/repositories/life_insurance_repository.dart';
import '../../../vehicle_docs/domain/repositories/vehicle_repository.dart';
import '../../../personal_ids/presentation/screens/personal_id_list_screen.dart';
import '../../../personal_ids/domain/repositories/personal_id_repository.dart';
import '../../../medical_records/presentation/screens/medical_record_list_screen.dart';
import '../../../medical_records/domain/repositories/medical_record_repository.dart';
import '../../../property/presentation/screens/property_list_screen.dart';
import '../../../property/domain/repositories/property_repository.dart';

class HomeScreen extends StatelessWidget {
  final AuthRepository authRepository;
  final ProfileRepository profileRepository;
  final HealthInsuranceRepository healthInsuranceRepository;
  final LifeInsuranceRepository lifeInsuranceRepository;
  final VehicleRepository vehicleRepository;
  final PersonalIdRepository personalIdRepository;
  final MedicalRecordRepository medicalRecordRepository;
  final PropertyRepository propertyRepository;

  const HomeScreen({
    Key? key,
    required this.authRepository,
    required this.profileRepository,
    required this.healthInsuranceRepository,
    required this.lifeInsuranceRepository,
    required this.vehicleRepository,
    required this.personalIdRepository,
    required this.medicalRecordRepository,
    required this.propertyRepository,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Category> categories = [
      Category(
        name: 'Health Insurance',
        icon: Icons.favorite_border,
        color: Colors.red,
        screen: HealthInsuranceScreen(repository: healthInsuranceRepository),
      ),
      Category(
        name: 'Life Insurance',
        icon: Icons.shield_outlined,
        color: Colors.blue,
        screen: LifeInsuranceScreen(repository: lifeInsuranceRepository),
      ),
      Category(
        name: 'Vehicle Docs',
        icon: Icons.directions_car_outlined,
        color: Colors.orange,
        screen: VehicleListScreen(repository: vehicleRepository),
      ),
      Category(
        name: 'Personal IDs',
        icon: Icons.badge_outlined,
        color: Colors.green,
        screen: PersonalIdListScreen(repository: personalIdRepository),
      ),
      Category(
        name: 'Medical Records',
        icon: Icons.medical_services_outlined,
        color: Colors.cyan,
        screen: MedicalRecordListScreen(repository: medicalRecordRepository),
      ),
      Category(
        name: 'Family Group',
        icon: Icons.family_restroom_outlined,
        color: Colors.teal,
      ),
      Category(
        name: 'Property',
        icon: Icons.home_work_outlined,
        color: Colors.brown,
        screen: PropertyListScreen(repository: propertyRepository),
      ),
      Category(
        name: 'Land',
        icon: Icons.landscape_outlined,
        color: Colors.lightGreen,
      ),
      Category(name: 'Investment', icon: Icons.trending_up, color: Colors.pink),
      Category(
        name: 'Important Notes',
        icon: Icons.note_alt_outlined,
        color: Colors.amber,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        elevation: 0,
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) =>
                          ProfileScreen(profileRepository: profileRepository),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async => await authRepository.signOut(),
          ),
        ],
      ),
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16.0,
              mainAxisSpacing: 16.0,
              childAspectRatio: 1.2,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return CategoryCard(category: category);
            },
          ),
        ),
      ),
    );
  }
}

class Category {
  final String name;
  final IconData icon;
  final Color color;
  final Widget? screen;

  Category({
    required this.name,
    required this.icon,
    required this.color,
    this.screen,
  });
}

class CategoryCard extends StatelessWidget {
  final Category category;

  const CategoryCard({Key? key, required this.category}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: InkWell(
          onTap: () {
            if (category.screen != null) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => category.screen!),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Tapped on ${category.name}')),
              );
            }
          },
          borderRadius: BorderRadius.circular(20),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 1.5,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(category.icon, size: 40, color: Colors.white),
                const SizedBox(height: 10),
                Text(
                  category.name,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
