import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:personal_vault/features/family_group/presentation/screens/permission_screen.dart';
import '../../domain/entities/family_member.dart';
import '../../domain/entities/family_invite.dart';
import '../../domain/repositories/family_repository.dart';
import '../widgets/family_member_card.dart';
import '../widgets/pending_invite_card.dart';
import 'view_shared_screen.dart';

class FamilyGroupScreen extends StatefulWidget {
  final FamilyRepository repository;
  const FamilyGroupScreen({Key? key, required this.repository})
    : super(key: key);

  @override
  _FamilyGroupScreenState createState() => _FamilyGroupScreenState();
}

class _FamilyGroupScreenState extends State<FamilyGroupScreen> {
  Future<void> _showInviteDialog(BuildContext context) async {
    final emailController = TextEditingController();
    final relationshipController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text('Invite Family Member'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email Address',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: relationshipController,
                  decoration: const InputDecoration(
                    labelText: 'Relationship (e.g., Spouse)',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.people_outline),
                  ),
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  try {
                    await widget.repository.inviteMember(
                      email: emailController.text,
                      relationship: relationshipController.text,
                    );
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Invitation Sent!')),
                    );
                  } catch (e) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('Error: $e')));
                  }
                }
              },
              child: const Text('Send Invite'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Family Group',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00C6FF), Color(0xFF0072FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: StreamBuilder<FamilyInvite?>(
            stream: widget.repository.getPendingInvite(),
            builder: (context, inviteSnapshot) {
              if (inviteSnapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              final pendingInvite = inviteSnapshot.data;
              if (pendingInvite != null) {
                return PendingInviteCard(
                  invite: pendingInvite,
                  onAccept:
                      () async => await widget.repository.acceptInvite(
                        pendingInvite.inviterId,
                      ),
                  onDecline:
                      () async => await widget.repository.declineInvite(),
                );
              }
              return StreamBuilder<List<FamilyMember>>(
                stream: widget.repository.getFamilyMembers(),
                builder: (context, memberSnapshot) {
                  if (memberSnapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (memberSnapshot.hasError) {
                    return Center(
                      child: Text('Error: ${memberSnapshot.error}'),
                    );
                  }
                  if (!memberSnapshot.hasData || memberSnapshot.data!.isEmpty) {
                    return const Center(
                      child: Text(
                        'No family members found. Invite one!',
                        style: TextStyle(color: Colors.white),
                      ),
                    );
                  }
                  final members = memberSnapshot.data!;
                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: members.length,
                    itemBuilder: (context, index) {
                      final member = members[index];
                      final isCurrentUser = member.uid == currentUserId;
                      return FamilyMemberCard(
                        member: member,
                        isCurrentUser: isCurrentUser,
                        onTap:
                            isCurrentUser
                                ? null
                                : () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (_) =>
                                              ViewSharedScreen(member: member),
                                    ),
                                  );
                                },
                        onManagePermissions:
                            isCurrentUser
                                ? null
                                : () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (_) => PermissionsScreen(
                                            repository: widget.repository,
                                            member: member,
                                          ),
                                    ),
                                  );
                                },
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showInviteDialog(context),
        label: const Text('Invite Member'),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF0072FF),
      ),
    );
  }
}
