import 'package:flutter/material.dart';
import 'dart:ui';
import '../../domain/entities/family_member.dart';

class FamilyMemberCard extends StatelessWidget {
  final FamilyMember member;
  final bool isCurrentUser;
  final VoidCallback? onTap;
  final VoidCallback? onManagePermissions;

  const FamilyMemberCard({
    Key? key,
    required this.member,
    this.isCurrentUser = false,
    this.onTap,
    this.onManagePermissions,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.3)),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 16,
            ),
            leading: CircleAvatar(
              backgroundColor: Colors.white.withOpacity(0.8),
              child: Text(
                member.name.isNotEmpty ? member.name[0] : '?',
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(
              member.name + (isCurrentUser ? ' (You)' : ''),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            subtitle: Text(
              member.email,
              style: const TextStyle(color: Colors.white70),
            ),
            trailing:
                isCurrentUser
                    ? null
                    : IconButton(
                      icon: const Icon(
                        Icons.shield_outlined,
                        color: Colors.white,
                      ),
                      tooltip: 'Manage Sharing',
                      onPressed: onManagePermissions,
                    ),
            onTap: onTap,
          ),
        ),
      ),
    );
  }
}
