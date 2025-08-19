import 'package:flutter/material.dart';
import '../../domain/entities/family_invite.dart';

class PendingInviteCard extends StatelessWidget {
  final FamilyInvite invite;
  final VoidCallback onAccept;
  final VoidCallback onDecline;

  const PendingInviteCard({
    Key? key,
    required this.invite,
    required this.onAccept,
    required this.onDecline,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        margin: const EdgeInsets.all(24),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Family Invitation',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              Text(
                '${invite.inviterName} has invited you to join their family group as their "${invite.relationship}".',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: onDecline,
                    child: const Text('Decline'),
                  ),
                  ElevatedButton(
                    onPressed: onAccept,
                    child: const Text('Accept Invite'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
