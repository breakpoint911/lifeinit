import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';

import 'features/authentication/presentation/screens/home_screen.dart';
import 'features/authentication/presentation/screens/login_screen.dart';
import 'features/authentication/data/repositories/auth_repository_impl.dart';
import 'features/authentication/data/datasources/auth_remote_datasource.dart';
import 'features/authentication/domain/repositories/auth_repository.dart';
import 'features/authentication/domain/entities/user.dart';

import 'features/land/domain/repositories/land_repositories.dart';
import 'features/life_insurance/repositories/life_insurance_repository_impl.dart';
import 'features/personal_ids/data/datasource/personal_id_remote_datasource.dart';
import 'features/personal_ids/data/repository/personal_id_repository_impl.dart';
import 'features/profile/data/datasources/profile_remote_datasource.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';
import 'features/profile/domain/repositories/profile_repository.dart';

import 'features/life_insurance/data/datasources/life_insurance_remote_datasource.dart';
import 'features/life_insurance/domain/repositories/life_insurance_repository.dart';

import 'features/health_insurance/data/datasources/health_insurance_remote_datasource.dart';
import 'features/health_insurance/data/repositories/health_insurance_repository_impl.dart';
import 'features/health_insurance/domain/repositories/health_insurance_repository.dart';

import 'features/vehicle_docs/data/datasources/vehicle_remote_datasource.dart';
import 'features/vehicle_docs/domain/repositories/vehicle_repository.dart';
import 'features/personal_ids/domain/repositories/personal_id_repository.dart';

import 'features/medical_records/data/datasources/medical_record_remote_datasource.dart';
import 'features/medical_records/data/repositories/medical_record_repository_impl.dart';
import 'features/medical_records/domain/repositories/medical_record_repository.dart';

import 'features/property/data/datasources/property_remote_datasource.dart';
import 'features/property/data/repositories/property_repository_impl.dart';
import 'features/property/domain/repositories/property_repository.dart';

import 'features/land/data/datasources/land_remote_datasource.dart';
import 'features/land/data/repositories/land_repository_impl.dart';

import 'features/emergency_contacts/data/datasources/emergency_contact_remote_datasource.dart';
import 'features/emergency_contacts/data/repositories/emergency_contact_repository_impl.dart';
import 'features/emergency_contacts/domain/repositories/emergency_contact_repository.dart';

// Import for Important Notes feature
import 'features/important_notes/data/datasources/important_note_remote_datasource.dart';
import 'features/important_notes/data/repositories/important_note_repository_impl.dart';
import 'features/important_notes/domain/repositories/important_note_repository.dart';

import 'features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'features/dashboard/domain/repositories/dashboard_repository.dart';
import 'features/vehicle_docs/repositories/vehicle_repository_impl.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // Dependency Injection Setup
  final firebaseAuth = firebase_auth.FirebaseAuth.instance;
  final firestore = FirebaseFirestore.instance;
  final firebaseStorage = FirebaseStorage.instance;

  final AuthRepository authRepository = AuthRepositoryImpl(
    AuthRemoteDataSourceImpl(firebaseAuth),
  );

  final ProfileRepository profileRepository = ProfileRepositoryImpl(
    ProfileRemoteDataSourceImpl(firestore),
  );

  final HealthInsuranceRepository healthInsuranceRepository =
      HealthInsuranceRepositoryImpl(
        HealthInsuranceRemoteDataSourceImpl(
          firestore: firestore,
          auth: firebaseAuth,
          storage: firebaseStorage,
        ),
      );

  final LifeInsuranceRepository lifeInsuranceRepository =
      LifeInsuranceRepositoryImpl(
        LifeInsuranceRemoteDataSourceImpl(
          firestore: firestore,
          auth: firebaseAuth,
          storage: firebaseStorage,
        ),
      );

  final VehicleRepository vehicleRepository = VehicleRepositoryImpl(
    VehicleRemoteDataSourceImpl(
      firestore: firestore,
      auth: firebaseAuth,
      storage: firebaseStorage,
    ),
  );

  final PersonalIdRepository personalIdRepository = PersonalIdRepositoryImpl(
    PersonalIdRemoteDataSourceImpl(
      firestore: firestore,
      auth: firebaseAuth,
      storage: firebaseStorage,
    ),
  );

  final MedicalRecordRepository medicalRecordRepository =
      MedicalRecordRepositoryImpl(
        MedicalRecordRemoteDataSourceImpl(
          firestore: firestore,
          auth: firebaseAuth,
          storage: firebaseStorage,
        ),
      );

  final PropertyRepository propertyRepository = PropertyRepositoryImpl(
    PropertyRemoteDataSourceImpl(
      firestore: firestore,
      auth: firebaseAuth,
      storage: firebaseStorage,
    ),
  );

  final LandRepository landRepository = LandRepositoryImpl(
    LandRemoteDataSourceImpl(
      firestore: firestore,
      auth: firebaseAuth,
      storage: firebaseStorage,
    ),
  );

  final EmergencyContactRepository emergencyContactRepository =
      EmergencyContactRepositoryImpl(
        EmergencyContactRemoteDataSourceImpl(
          firestore: firestore,
          auth: firebaseAuth,
        ),
      );

  final ImportantNoteRepository importantNoteRepository =
      ImportantNoteRepositoryImpl(
        ImportantNoteRemoteDataSourceImpl(
          firestore: firestore,
          auth: firebaseAuth,
        ),
      );

  final DashboardRepository dashboardRepository = DashboardRepositoryImpl(
    DashboardRemoteDataSourceImpl(firestore: firestore, auth: firebaseAuth),
  );

  runApp(
    MyApp(
      authRepository: authRepository,
      profileRepository: profileRepository,
      healthInsuranceRepository: healthInsuranceRepository,
      lifeInsuranceRepository: lifeInsuranceRepository,
      vehicleRepository: vehicleRepository,
      personalIdRepository: personalIdRepository,
      medicalRecordRepository: medicalRecordRepository,
      propertyRepository: propertyRepository,
      landRepository: landRepository,
      emergencyContactRepository: emergencyContactRepository,
      importantNoteRepository: importantNoteRepository,
      dashboardRepository: dashboardRepository,
    ),
  );
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;
  final ProfileRepository profileRepository;
  final HealthInsuranceRepository healthInsuranceRepository;
  final LifeInsuranceRepository lifeInsuranceRepository;
  final VehicleRepository vehicleRepository;
  final PersonalIdRepository personalIdRepository;
  final MedicalRecordRepository medicalRecordRepository;
  final PropertyRepository propertyRepository;
  final LandRepository landRepository;
  final EmergencyContactRepository emergencyContactRepository;
  final ImportantNoteRepository importantNoteRepository;
  final DashboardRepository dashboardRepository;

  const MyApp({
    Key? key,
    required this.authRepository,
    required this.profileRepository,
    required this.healthInsuranceRepository,
    required this.lifeInsuranceRepository,
    required this.vehicleRepository,
    required this.personalIdRepository,
    required this.medicalRecordRepository,
    required this.propertyRepository,
    required this.landRepository,
    required this.emergencyContactRepository,
    required this.importantNoteRepository,
    required this.dashboardRepository,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Life Vault',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[50],
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
        // ... other theme settings
      ),
      home: StreamBuilder<User?>(
        stream: authRepository.user,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          } else if (snapshot.hasData) {
            return HomeScreen(
              authRepository: authRepository,
              profileRepository: profileRepository,
              healthInsuranceRepository: healthInsuranceRepository,
              lifeInsuranceRepository: lifeInsuranceRepository,
              vehicleRepository: vehicleRepository,
              personalIdRepository: personalIdRepository,
              medicalRecordRepository: medicalRecordRepository,
              propertyRepository: propertyRepository,
              landRepository: landRepository,
              emergencyContactRepository: emergencyContactRepository,
              importantNoteRepository: importantNoteRepository,
              dashboardRepository: dashboardRepository,
            );
          } else {
            return LoginScreen(
              authRepository: authRepository,
              profileRepository: profileRepository,
            );
          }
        },
      ),
    );
  }
}
