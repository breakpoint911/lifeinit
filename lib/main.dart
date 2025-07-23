import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_fonts/google_fonts.dart';

import 'features/authentication/presentation/screens/home_screen.dart';
import 'features/authentication/presentation/screens/login_screen.dart';
import 'features/authentication/data/repositories/auth_repository_impl.dart';
import 'features/authentication/data/datasources/auth_remote_datasource.dart';
import 'features/authentication/domain/repositories/auth_repository.dart';
import 'features/authentication/domain/entities/user.dart';

import 'features/life_insurance/repositories/life_insurance_repository_impl.dart';
import 'features/profile/data/datasources/profile_remote_datasource.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';
import 'features/profile/domain/repositories/profile_repository.dart';

// Import for Life Insurance feature
import 'features/life_insurance/data/datasources/life_insurance_remote_datasource.dart';
import 'features/life_insurance/domain/repositories/life_insurance_repository.dart';

// Import for Health Insurance feature
import 'features/health_insurance/data/datasources/health_insurance_remote_datasource.dart';
import 'features/health_insurance/data/repositories/health_insurance_repository_impl.dart';
import 'features/health_insurance/domain/repositories/health_insurance_repository.dart';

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

  // Add Health Insurance Repository
  final HealthInsuranceRepository healthInsuranceRepository =
      HealthInsuranceRepositoryImpl(
        HealthInsuranceRemoteDataSourceImpl(
          firestore: firestore,
          auth: firebaseAuth,
          storage: firebaseStorage,
        ),
      );

  // Add Life Insurance Repository
  final LifeInsuranceRepository lifeInsuranceRepository =
      LifeInsuranceRepositoryImpl(
        LifeInsuranceRemoteDataSourceImpl(
          firestore: firestore,
          auth: firebaseAuth,
          storage: firebaseStorage,
        ),
      );

  runApp(
    MyApp(
      authRepository: authRepository,
      profileRepository: profileRepository,
      healthInsuranceRepository:
          healthInsuranceRepository, // Pass the new repository
      lifeInsuranceRepository: lifeInsuranceRepository,
    ),
  );
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;
  final ProfileRepository profileRepository;
  final HealthInsuranceRepository healthInsuranceRepository;
  final LifeInsuranceRepository lifeInsuranceRepository;

  const MyApp({
    Key? key,
    required this.authRepository,
    required this.profileRepository,
    required this.healthInsuranceRepository,
    required this.lifeInsuranceRepository,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Life Vault',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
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
              healthInsuranceRepository:
                  healthInsuranceRepository, // Pass down to HomeScreen
              lifeInsuranceRepository: lifeInsuranceRepository,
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
