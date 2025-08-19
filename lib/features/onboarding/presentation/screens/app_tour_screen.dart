import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import '../../../authentication/presentation/screens/home_screen.dart';
import '../../../debt/domain/repositories/debt_repository.dart';
import '../../../land/domain/repositories/land_repositories.dart';
import '../../services/onboarding_service.dart';
// Import all the repositories that HomeScreen needs
import '../../../authentication/domain/repositories/auth_repository.dart';
import '../../../profile/domain/repositories/profile_repository.dart';
import '../../../health_insurance/domain/repositories/health_insurance_repository.dart';
import '../../../life_insurance/domain/repositories/life_insurance_repository.dart';
import '../../../vehicle_docs/domain/repositories/vehicle_repository.dart';
import '../../../personal_ids/domain/repositories/personal_id_repository.dart';
import '../../../medical_records/domain/repositories/medical_record_repository.dart';
import '../../../property/domain/repositories/property_repository.dart';
import '../../../emergency_contacts/domain/repositories/emergency_contact_repository.dart';
import '../../../important_notes/domain/repositories/important_note_repository.dart';
import '../../../dashboard/domain/repositories/dashboard_repository.dart';
import '../../../family_group/domain/repositories/family_repository.dart';
import '../../../shared_data/domain/repositories/shared_data_repository.dart';

class AppTourScreen extends StatelessWidget {
  // Add all repositories to the constructor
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

  const AppTourScreen({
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

  void _onTourComplete(BuildContext context) {
    OnboardingService.setTourSeen();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder:
            (_) => HomeScreen(
              // Pass all the repositories to the HomeScreen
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

  @override
  Widget build(BuildContext context) {
    const pageDecoration = PageDecoration(
      titleTextStyle: TextStyle(fontSize: 28.0, fontWeight: FontWeight.w700),
      bodyTextStyle: TextStyle(fontSize: 19.0),
      bodyPadding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
      pageColor: Colors.white,
      imagePadding: EdgeInsets.zero,
    );

    return IntroductionScreen(
      pages: [
        PageViewModel(
          title: "Welcome to LIFEINIT",
          body:
              "Your single, secure vault for all of life's important information.",
          image: const Center(child: Icon(Icons.shield_outlined, size: 175.0)),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Organize Everything",
          body:
              "Easily add and manage insurance policies, vehicle documents, personal IDs, and more.",
          image: const Center(
            child: Icon(Icons.folder_copy_outlined, size: 175.0),
          ),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Share with Family",
          body:
              "Securely share critical information with your family for peace of mind in any emergency.",
          image: const Center(
            child: Icon(Icons.family_restroom_outlined, size: 175.0),
          ),
          decoration: pageDecoration,
        ),
      ],
      onDone: () => _onTourComplete(context),
      onSkip: () => _onTourComplete(context),
      showSkipButton: true,
      skip: const Text('Skip'),
      next: const Icon(Icons.arrow_forward),
      done: const Text('Done', style: TextStyle(fontWeight: FontWeight.w600)),
      dotsDecorator: DotsDecorator(
        size: const Size.square(10.0),
        activeSize: const Size(20.0, 10.0),
        activeColor: Theme.of(context).primaryColor,
        color: Colors.black26,
        spacing: const EdgeInsets.symmetric(horizontal: 3.0),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.0),
        ),
      ),
    );
  }
}
