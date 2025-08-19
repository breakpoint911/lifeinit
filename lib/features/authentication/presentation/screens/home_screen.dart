import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:flutter/services.dart';
<<<<<<< HEAD
import 'package:personal_vault/features/shared_data/domain/repositories/shared_data_repository.dart';

// Core
import '../../../dashboard/presentation/widgets/family_invite_card.dart';
import '../../../debt/domain/repositories/debt_repository.dart';
import '../../../debt/presentation/screens/debt_list_screen.dart';
import '../../../family_group/domain/entities/family_member.dart';
=======
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
import '../../../land/domain/repositories/land_repositories.dart';
import '../../../land/presentations/screens/land_list_screen.dart';
import '../../../profile/presentation/profile_screen.dart';
import '../../../vehicle_docs/presentation/vehicle_list_screen.dart';
import '../../domain/repositories/auth_repository.dart';

// Dashboard Widgets & Repositories
import '../../../dashboard/presentation/widgets/personalized_greeting.dart';
import '../../../dashboard/presentation/widgets/summary_card.dart';
import '../../../dashboard/presentation/widgets/upcoming_expiries_section.dart';
import '../../../dashboard/domain/repositories/dashboard_repository.dart';

// Feature Screens & Repositories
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
import '../../../emergency_contacts/presentation/screens/emergency_contact_list_screen.dart';
import '../../../emergency_contacts/domain/repositories/emergency_contact_repository.dart';
import '../../../important_notes/presentation/screens/important_note_list_screen.dart';
import '../../../important_notes/domain/repositories/important_note_repository.dart';
<<<<<<< HEAD
import '../../../family_group/presentation/screens/family_group_screen.dart';
import '../../../family_group/domain/repositories/family_repository.dart';
=======
import '../../../dashboard/presentation/widgets/personalized_greeting.dart';
import '../../../dashboard/presentation/widgets/upcoming_expiries_section.dart';
import '../../../dashboard/presentation/widgets/summary_card.dart';
import '../../../dashboard/domain/repositories/dashboard_repository.dart';
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13

class HomeScreen extends StatefulWidget {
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
<<<<<<< HEAD
  final FamilyRepository familyRepository;
  final DebtRepository debtRepository;
  final SharedDataRepository sharedDataRepository;
=======
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13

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
    required this.landRepository,
    required this.emergencyContactRepository,
    required this.importantNoteRepository,
    required this.dashboardRepository,
<<<<<<< HEAD
    required this.familyRepository,
    required this.debtRepository,
    required this.sharedDataRepository,
=======
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
  }) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
<<<<<<< HEAD
  final TextEditingController _searchController = TextEditingController();
  double _scrollOffset = 0.0;
  String _searchQuery = '';
=======
  double _scrollOffset = 0.0;
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() {
        _scrollOffset = _scrollController.offset;
      });
    });
<<<<<<< HEAD
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
=======
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
  }

  @override
  void dispose() {
    _scrollController.dispose();
<<<<<<< HEAD
    _searchController.dispose();
=======
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Category> allCategories = [
      Category(
        name: 'Health Insurance',
        icon: Icons.favorite_border,
        screen: HealthInsuranceScreen(
          repository: widget.healthInsuranceRepository,
<<<<<<< HEAD
          profileRepository: widget.profileRepository,
=======
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
        ),
      ),
      Category(
        name: 'Life Insurance',
        icon: Icons.shield_outlined,
        screen: LifeInsuranceScreen(repository: widget.lifeInsuranceRepository),
      ),
      Category(
        name: 'Vehicle Docs',
        icon: Icons.directions_car_outlined,
        screen: VehicleListScreen(repository: widget.vehicleRepository),
      ),
      Category(
        name: 'Personal IDs',
        icon: Icons.badge_outlined,
        screen: PersonalIdListScreen(repository: widget.personalIdRepository),
      ),
      Category(
        name: 'Medical Records',
        icon: Icons.medical_services_outlined,
        screen: MedicalRecordListScreen(
          repository: widget.medicalRecordRepository,
        ),
      ),
      Category(
        name: 'Emergency Contacts',
        icon: Icons.contact_phone_outlined,
<<<<<<< HEAD
        screen: EmergencyContactListScreen(
          repository: widget.emergencyContactRepository,
        ),
=======
        screen: const EmergencyContactListScreen(),
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
      ),
      Category(
        name: 'Property',
        icon: Icons.home_work_outlined,
        screen: PropertyListScreen(repository: widget.propertyRepository),
      ),
      Category(
        name: 'Land',
        icon: Icons.landscape_outlined,
        screen: LandListScreen(repository: widget.landRepository),
      ),
<<<<<<< HEAD
      Category(
        name: 'Debts',
        icon: Icons.money_off_csred_outlined,
        screen: DebtListScreen(repository: widget.debtRepository),
      ),
=======
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
      Category(name: 'Investment', icon: Icons.trending_up, isUpcoming: true),
      Category(
        name: 'Important Notes',
        icon: Icons.note_alt_outlined,
        screen: ImportantNoteListScreen(
          repository: widget.importantNoteRepository,
        ),
      ),
    ];

    final filteredCategories =
        allCategories.where((category) {
          return category.name.toLowerCase().contains(
            _searchQuery.toLowerCase(),
          );
        }).toList();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: const [Color(0xFF00C6FF), Color(0xFF0072FF)],
            begin: Alignment(-1.0, -1.0 + (_scrollOffset * 0.001)),
            end: Alignment(1.0, 1.0 - (_scrollOffset * 0.001)),
          ),
        ),
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverAppBar(
              title: const Text(
                'Dashboard',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              backgroundColor: Colors.white.withOpacity(0.1),
              elevation: 0,
              pinned: true,
              actions: <Widget>[
                IconButton(
                  icon: const Icon(Icons.account_circle, color: Colors.white),
                  onPressed:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => ProfileScreen(
                                profileRepository: widget.profileRepository,
<<<<<<< HEAD
                                familyRepository: widget.familyRepository,
=======
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
                              ),
                        ),
                      ),
                ),
                IconButton(
                  icon: const Icon(Icons.logout, color: Colors.white),
                  onPressed: () async => await widget.authRepository.signOut(),
                ),
              ],
            ),
            SliverPadding(
              padding: const EdgeInsets.all(16.0),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
<<<<<<< HEAD
                  PersonalizedGreeting(),
                  const SizedBox(height: 16),
                  SummaryCard(repository: widget.dashboardRepository),
                  const SizedBox(height: 10),
                  UpcomingExpiriesSection(
                    repository: widget.dashboardRepository,
                  ),
                  const SizedBox(height: 10),
                  SmartFamilyCard(repository: widget.familyRepository),
                  const SizedBox(height: 16),
                  GlassmorphicSearchBar(controller: _searchController),
                  const SizedBox(height: 16),
=======
                  // Corrected: Pass the repository to the widget
                  PersonalizedGreeting(repository: widget.profileRepository),
                  const SizedBox(height: 24),
                  SummaryCard(repository: widget.dashboardRepository),
                  const SizedBox(height: 24),
                  UpcomingExpiriesSection(
                    repository: widget.dashboardRepository,
                  ),
                  const GlassmorphicSearchBar(),
                  const SizedBox(height: 24),
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
                ]),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              sliver: SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16.0,
                  mainAxisSpacing: 16.0,
                  childAspectRatio: 1.2,
                ),
<<<<<<< HEAD
                itemCount: filteredCategories.length,
                itemBuilder: (context, index) {
                  return AnimatedGridItem(
                    index: index,
                    child: CategoryCard(category: filteredCategories[index]),
=======
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return AnimatedGridItem(
                    index: index,
                    child: CategoryCard(category: categories[index]),
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
                  );
                },
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
    );
  }
}

class Category {
  final String name;
  final IconData icon;
  final Widget? screen;
  final bool isUpcoming;

  Category({
    required this.name,
    required this.icon,
    this.screen,
    this.isUpcoming = false,
  });
}

class CategoryCard extends StatefulWidget {
  final Category category;
  const CategoryCard({Key? key, required this.category}) : super(key: key);

  @override
  _CategoryCardState createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _isPressed ? 0.95 : 1.0,
      duration: const Duration(milliseconds: 150),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: InkWell(
            onTapDown: (_) {
              setState(() => _isPressed = true);
              HapticFeedback.lightImpact();
            },
            onTapUp: (_) => setState(() => _isPressed = false),
            onTapCancel: () => setState(() => _isPressed = false),
            onTap: () {
              if (widget.category.isUpcoming) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('This feature is coming soon!')),
                );
              } else if (widget.category.screen != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => widget.category.screen!,
                  ),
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
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(widget.category.icon, size: 40, color: Colors.white),
                      const SizedBox(height: 10),
                      Text(
                        widget.category.name,
                        textAlign: TextAlign.center,
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  if (widget.category.isUpcoming)
                    Positioned(
                      bottom: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'Upcoming',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

<<<<<<< HEAD
class SmartFamilyCard extends StatelessWidget {
  final FamilyRepository repository;
  const SmartFamilyCard({Key? key, required this.repository}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<FamilyMember>>(
      stream: repository.getFamilyMembers(),
      builder: (context, snapshot) {
        bool isSolo = !snapshot.hasData || snapshot.data!.length <= 1;
        String title = isSolo ? 'Secure Your Family' : 'Family Group';
        String subtitle =
            isSolo
                ? 'Invite members to share documents.'
                : 'View members and manage sharing.';

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.white.withOpacity(0.4),
                Colors.white.withOpacity(0.2),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.5)),
          ),
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => FamilyGroupScreen(repository: repository),
                ),
              );
            },
            child: Row(
              children: [
                const Icon(
                  Icons.family_restroom_outlined,
                  color: Colors.white,
                  size: 40,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, color: Colors.white),
              ],
            ),
          ),
        );
      },
    );
  }
}

=======
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
class AnimatedGridItem extends StatefulWidget {
  final int index;
  final Widget child;
  const AnimatedGridItem({Key? key, required this.index, required this.child})
    : super(key: key);

  @override
  _AnimatedGridItemState createState() => _AnimatedGridItemState();
}

class _AnimatedGridItemState extends State<AnimatedGridItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Future.delayed(Duration(milliseconds: widget.index * 100), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(position: _slideAnimation, child: widget.child),
    );
  }
}

class GlassmorphicSearchBar extends StatelessWidget {
<<<<<<< HEAD
  final TextEditingController controller;
  const GlassmorphicSearchBar({Key? key, required this.controller})
    : super(key: key);
=======
  const GlassmorphicSearchBar({Key? key}) : super(key: key);
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.3)),
          ),
<<<<<<< HEAD
          child: TextField(
            controller: controller,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              hintText: 'Search categories...',
=======
          child: const TextField(
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Search your vault...',
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
              hintStyle: TextStyle(color: Colors.white70),
              prefixIcon: Icon(Icons.search, color: Colors.white),
              border: InputBorder.none,
            ),
          ),
        ),
      ),
    );
  }
}
