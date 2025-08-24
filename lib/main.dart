import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

// Authentication
import 'features/authentication/presentation/screens/home_screen.dart';
import 'features/authentication/presentation/screens/login_screen.dart';
import 'features/authentication/data/repositories/auth_repository_impl.dart';
import 'features/authentication/data/datasources/auth_remote_datasource.dart';
import 'features/authentication/domain/repositories/auth_repository.dart';
import 'features/authentication/domain/entities/user.dart';

// Profile
import 'features/debt/data/datasources/debt_remote_datasource.dart';
import 'features/debt/data/repositories/debt_repository_impl.dart';
import 'features/debt/domain/repositories/debt_repository.dart';
import 'features/land/domain/repositories/land_repositories.dart';
import 'features/life_insurance/repositories/life_insurance_repository_impl.dart';
import 'features/notification/services/notification_service.dart';
import 'features/onboarding/presentation/screens/app_tour_screen.dart';
import 'features/onboarding/services/onboarding_service.dart';
import 'features/personal_ids/data/datasource/personal_id_remote_datasource.dart';
import 'features/personal_ids/data/repository/personal_id_repository_impl.dart';
import 'features/profile/data/datasources/profile_remote_datasource.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';
import 'features/profile/domain/repositories/profile_repository.dart';

// Life Insurance
import 'features/life_insurance/data/datasources/life_insurance_remote_datasource.dart';
import 'features/life_insurance/data/datasources/life_insurance_remote_datasource.dart';
import 'features/life_insurance/domain/repositories/life_insurance_repository.dart';

// Health Insurance
import 'features/health_insurance/data/datasources/health_insurance_remote_datasource.dart';
import 'features/health_insurance/data/repositories/health_insurance_repository_impl.dart';
import 'features/health_insurance/domain/repositories/health_insurance_repository.dart';

// Vehicle Docs
import 'features/profile/providers/user_profile_provider.dart';
import 'features/security/services/presentation/screens/unlock_screen.dart';
import 'features/shared/services/deletion_service.dart';
import 'features/shared_data/data/datasources/shared_data_remote_datasource.dart';
import 'features/shared_data/data/repositories/shared_data_repository_impl.dart';
import 'features/shared_data/domain/repositories/shared_data_repository.dart';
import 'features/vehicle_docs/data/datasources/vehicle_remote_datasource.dart';
import 'features/vehicle_docs/domain/repositories/vehicle_repository.dart';

// Personal IDs
import 'features/personal_ids/domain/repositories/personal_id_repository.dart';

// Medical Records
import 'features/medical_records/data/datasources/medical_record_remote_datasource.dart';
import 'features/medical_records/data/repositories/medical_record_repository_impl.dart';
import 'features/medical_records/domain/repositories/medical_record_repository.dart';

// Property
import 'features/property/data/datasources/property_remote_datasource.dart';
import 'features/property/data/repositories/property_repository_impl.dart';
import 'features/property/domain/repositories/property_repository.dart';

// Land
import 'features/land/data/datasources/land_remote_datasource.dart';
import 'features/land/data/repositories/land_repository_impl.dart';

// Emergency Contacts
import 'features/emergency_contacts/data/datasources/emergency_contact_remote_datasource.dart';
import 'features/emergency_contacts/data/repositories/emergency_contact_repository_impl.dart';
import 'features/emergency_contacts/domain/repositories/emergency_contact_repository.dart';

// Important Notes
import 'features/important_notes/data/datasources/important_note_remote_datasource.dart';
import 'features/important_notes/data/repositories/important_note_repository_impl.dart';
import 'features/important_notes/domain/repositories/important_note_repository.dart';

// Dashboard
import 'features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'features/dashboard/domain/repositories/dashboard_repository.dart';

// Family Group
import 'features/family_group/data/datasources/family_remote_datasource.dart';
import 'features/family_group/data/repositories/family_repository_impl.dart';
import 'features/family_group/domain/repositories/family_repository.dart';

// Security
import 'features/security/services/security_preference_service.dart';

// Debts
import 'features/vehicle_docs/repositories/vehicle_repository_impl.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().init();
  await Firebase.initializeApp();

  // Dependency Injection Setup
  final firebaseAuth = firebase_auth.FirebaseAuth.instance;
  final firestore = FirebaseFirestore.instance;
  final firebaseStorage = FirebaseStorage.instance;

  final deletionService = DeletionService(
    firestore: firestore,
    auth: firebaseAuth,
    storage: firebaseStorage,
  );
  final authRepository = AuthRepositoryImpl(
    AuthRemoteDataSourceImpl(firebaseAuth),
  );
  final profileRepository = ProfileRepositoryImpl(
    ProfileRemoteDataSourceImpl(firestore),
  );
  final healthInsuranceRepository = HealthInsuranceRepositoryImpl(
    remoteDataSource: HealthInsuranceRemoteDataSourceImpl(
      firestore: firestore,
      auth: firebaseAuth,
      storage: firebaseStorage,
    ),
    deletionService: deletionService,
  );
  final lifeInsuranceRepository = LifeInsuranceRepositoryImpl(
    remoteDataSource: LifeInsuranceRemoteDataSourceImpl(
      firestore: firestore,
      auth: firebaseAuth,
      storage: firebaseStorage,
    ),
    deletionService: deletionService,
  );
  final vehicleRepository = VehicleRepositoryImpl(
    remoteDataSource: VehicleRemoteDataSourceImpl(
      firestore: firestore,
      auth: firebaseAuth,
      storage: firebaseStorage,
    ),
    deletionService: deletionService,
  );
  final personalIdRepository = PersonalIdRepositoryImpl(
    remoteDataSource: PersonalIdRemoteDataSourceImpl(
      firestore: firestore,
      auth: firebaseAuth,
      storage: firebaseStorage,
    ),
    deletionService: deletionService,
  );
  final medicalRecordRepository = MedicalRecordRepositoryImpl(
    remoteDataSource: MedicalRecordRemoteDataSourceImpl(
      firestore: firestore,
      auth: firebaseAuth,
      storage: firebaseStorage,
    ),
    deletionService: deletionService,
  );
  final propertyRepository = PropertyRepositoryImpl(
    remoteDataSource: PropertyRemoteDataSourceImpl(
      firestore: firestore,
      auth: firebaseAuth,
      storage: firebaseStorage,
    ),
    deletionService: deletionService,
  );
  final landRepository = LandRepositoryImpl(
    remoteDataSource: LandRemoteDataSourceImpl(
      firestore: firestore,
      auth: firebaseAuth,
      storage: firebaseStorage,
    ),
    deletionService: deletionService,
  );
  final emergencyContactRepository = EmergencyContactRepositoryImpl(
    remoteDataSource: EmergencyContactRemoteDataSourceImpl(
      firestore: firestore,
      auth: firebaseAuth,
    ),
    deletionService: deletionService,
  );
  final importantNoteRepository = ImportantNoteRepositoryImpl(
    remoteDataSource: ImportantNoteRemoteDataSourceImpl(
      firestore: firestore,
      auth: firebaseAuth,
    ),
    deletionService: deletionService,
  );
  final dashboardRepository = DashboardRepositoryImpl(
    DashboardRemoteDataSourceImpl(firestore: firestore, auth: firebaseAuth),
  );
  final familyRepository = FamilyRepositoryImpl(
    FamilyRemoteDataSourceImpl(firestore: firestore, auth: firebaseAuth),
  );
  final debtRepository = DebtRepositoryImpl(
    remoteDataSource: DebtRemoteDataSourceImpl(
      firestore: firestore,
      auth: firebaseAuth,
      storage: firebaseStorage,
    ),
    deletionService: deletionService,
  );
  final sharedDataRepository = SharedDataRepositoryImpl(
    remoteDataSource: SharedDataRemoteDataSourceImpl(
      firestore: firestore,
      auth: firebaseAuth,
    ),
  );

  runApp(
    ChangeNotifierProvider(
      create: (_) => UserProfileProvider(profileRepository),
      child: MyApp(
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
        familyRepository: familyRepository,
        debtRepository: debtRepository,
        sharedDataRepository: sharedDataRepository,
      ),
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
  final FamilyRepository familyRepository;
  final DebtRepository debtRepository;
  final SharedDataRepository sharedDataRepository;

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
    required this.familyRepository,
    required this.debtRepository,
    required this.sharedDataRepository,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LIFEINIT',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[50],
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
      ),
      home: AuthWrapper(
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
        familyRepository: familyRepository,
        debtRepository: debtRepository,
        sharedDataRepository: sharedDataRepository,
      ),
    );
  }
}

class AuthWrapper extends StatefulWidget {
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
  final FamilyRepository familyRepository;
  final DebtRepository debtRepository;
  final SharedDataRepository sharedDataRepository;

  const AuthWrapper({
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
    required this.familyRepository,
    required this.debtRepository,
    required this.sharedDataRepository,
  }) : super(key: key);

  @override
  _AuthWrapperState createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> with WidgetsBindingObserver {
  bool _isUnlocked = false;
  bool _isBiometricEnabled = false;
  AppLifecycleState? _lastLifecycleState;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkBiometricPreference();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _checkBiometricPreference() async {
    _isBiometricEnabled =
        await SecurityPreferenceService.isBiometricAuthenticationEnabled();
    if (!_isBiometricEnabled) {
      setState(() => _isUnlocked = true);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_isBiometricEnabled &&
        state == AppLifecycleState.resumed &&
        _lastLifecycleState == AppLifecycleState.paused) {
      setState(() => _isUnlocked = false);
    }
    _lastLifecycleState = state;
  }

  @override
  Widget build(BuildContext context) {
    final userProfileProvider = Provider.of<UserProfileProvider>(
      context,
      listen: false,
    );
    return StreamBuilder<User?>(
      stream: widget.authRepository.user,
      builder: (context, userSnapshot) {
        if (userSnapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (userSnapshot.hasData) {
          userProfileProvider.fetchUserProfile(userSnapshot.data!.uid);
          // User is logged in, now check for tour and biometric lock
          return FutureBuilder<bool>(
            future: OnboardingService.hasSeenTour(),
            builder: (context, tourSnapshot) {
              if (tourSnapshot.connectionState == ConnectionState.waiting) {
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }

              final hasSeenTour = tourSnapshot.data ?? false;

              if (!hasSeenTour) {
                return AppTourScreen(
                  authRepository: widget.authRepository,
                  profileRepository: widget.profileRepository,
                  healthInsuranceRepository: widget.healthInsuranceRepository,
                  lifeInsuranceRepository: widget.lifeInsuranceRepository,
                  vehicleRepository: widget.vehicleRepository,
                  personalIdRepository: widget.personalIdRepository,
                  medicalRecordRepository: widget.medicalRecordRepository,
                  propertyRepository: widget.propertyRepository,
                  landRepository: widget.landRepository,
                  emergencyContactRepository: widget.emergencyContactRepository,
                  importantNoteRepository: widget.importantNoteRepository,
                  dashboardRepository: widget.dashboardRepository,
                  familyRepository: widget.familyRepository,
                  debtRepository: widget.debtRepository,
                  sharedDataRepository: widget.sharedDataRepository,
                );
              }

              if (_isBiometricEnabled && !_isUnlocked) {
                return UnlockScreen(
                  onUnlockSuccess: () => setState(() => _isUnlocked = true),
                );
              }

              return HomeScreen(
                authRepository: widget.authRepository,
                profileRepository: widget.profileRepository,
                healthInsuranceRepository: widget.healthInsuranceRepository,
                lifeInsuranceRepository: widget.lifeInsuranceRepository,
                vehicleRepository: widget.vehicleRepository,
                personalIdRepository: widget.personalIdRepository,
                medicalRecordRepository: widget.medicalRecordRepository,
                propertyRepository: widget.propertyRepository,
                landRepository: widget.landRepository,
                emergencyContactRepository: widget.emergencyContactRepository,
                importantNoteRepository: widget.importantNoteRepository,
                dashboardRepository: widget.dashboardRepository,
                familyRepository: widget.familyRepository,
                debtRepository: widget.debtRepository,
                sharedDataRepository: widget.sharedDataRepository,
              );
            },
          );
        } else {
          // User is not logged in
          _isUnlocked = false;
          userProfileProvider.clearUserProfile();
          return LoginScreen(
            authRepository: widget.authRepository,
            profileRepository: widget.profileRepository,
            familyRepository: widget.familyRepository,
          );
        }
      },
    );
  }
}
