import 'package:flutter/material.dart';
import '../../../family_group/presentation/screens/family_group_screen.dart';
import '../../../family_group/domain/repositories/family_repository.dart';

class FamilyInviteCard extends StatelessWidget {
  final FamilyRepository repository;
  const FamilyInviteCard({Key? key, required this.repository})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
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
              children: [
                const Text(
                  'Secure Your Family',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Invite family members to share important documents in case of an emergency.',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  // CORRECTED: Pass the repository to the FamilyGroupScreen
                  builder:
                      (context) => FamilyGroupScreen(repository: repository),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
