import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/family_member_model.dart';
import '../../domain/entities/family_invite.dart';

abstract class FamilyRemoteDataSource {
  Future<void> inviteMember({
    required String email,
    required String relationship,
  });
  Stream<List<FamilyMemberModel>> getFamilyMembers();
  Future<void> processNewUserRegistration({
    required String userId,
    required String userName,
    required String userEmail,
  });
  Stream<FamilyInvite?> getPendingInvite();
  Future<void> acceptInvite(String inviterId);
  Future<void> declineInvite();
  // New methods for permissions
  Future<List<String>> getSharedCategories({required String forMemberId});
  Future<void> updateSharedCategories({
    required String forMemberId,
    required List<String> categories,
  });
}

class FamilyRemoteDataSourceImpl implements FamilyRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  FamilyRemoteDataSourceImpl({required this.firestore, required this.auth});

  @override
  Future<void> inviteMember({
    required String email,
    required String relationship,
  }) async {
    final currentUser = auth.currentUser;
    if (currentUser == null) throw Exception('User not logged in');
    final userDoc =
        await firestore.collection('users').doc(currentUser.uid).get();
    final inviterName = userDoc.data()?['name'] ?? 'Someone';
    await firestore.collection('invites').doc(email).set({
      'inviterId': currentUser.uid,
      'inviterName': inviterName,
      'relationship': relationship,
      'status': 'pending',
      'invitedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Stream<List<FamilyMemberModel>> getFamilyMembers() async* {
    final currentUser = auth.currentUser;
    if (currentUser == null) throw Exception('User not logged in');
    final userDoc =
        await firestore.collection('users').doc(currentUser.uid).get();
    final familyId = userDoc.data()?['familyId'];
    if (familyId == null) {
      yield [];
      return;
    }
    yield* firestore
        .collection('users')
        .where('familyId', isEqualTo: familyId)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => FamilyMemberModel.fromMap(doc.id, doc.data()))
                  .toList(),
        );
  }

  @override
  Future<void> processNewUserRegistration({
    required String userId,
    required String userName,
    required String userEmail,
  }) async {
    final newFamilyDoc = await firestore.collection('families').add({
      'createdAt': FieldValue.serverTimestamp(),
      'ownerId': userId,
    });
    await firestore.collection('users').doc(userId).set({
      'uid': userId,
      'name': userName,
      'email': userEmail,
      'familyId': newFamilyDoc.id,
      'subscriptionTier': 'free',
    });
  }

  @override
  Stream<FamilyInvite?> getPendingInvite() {
    final currentUserEmail = auth.currentUser?.email;
    if (currentUserEmail == null) return Stream.value(null);
    return firestore
        .collection('invites')
        .doc(currentUserEmail)
        .snapshots()
        .map((snapshot) {
          if (snapshot.exists && snapshot.data()?['status'] == 'pending') {
            final data = snapshot.data()!;
            return FamilyInvite(
              inviterId: data['inviterId'],
              inviterName: data['inviterName'],
              relationship: data['relationship'],
            );
          }
          return null;
        });
  }

  @override
  Future<void> acceptInvite(String inviterId) async {
    final currentUser = auth.currentUser;
    if (currentUser == null) throw Exception('User not logged in');
    final inviterDoc = await firestore.collection('users').doc(inviterId).get();
    final familyId = inviterDoc.data()?['familyId'];
    if (familyId == null) throw Exception('Inviter is not in a family.');
    await firestore.collection('users').doc(currentUser.uid).update({
      'familyId': familyId,
    });
    await firestore.collection('invites').doc(currentUser.email).update({
      'status': 'accepted',
    });
  }

  @override
  Future<void> declineInvite() async {
    final currentUser = auth.currentUser;
    if (currentUser == null) throw Exception('User not logged in');
    await firestore.collection('invites').doc(currentUser.email).update({
      'status': 'declined',
    });
  }

  @override
  Future<List<String>> getSharedCategories({
    required String forMemberId,
  }) async {
    final currentUser = auth.currentUser;
    if (currentUser == null) throw Exception('User not logged in');

    final userDoc =
        await firestore.collection('users').doc(currentUser.uid).get();
    final permissions =
        userDoc.data()?['sharingPermissions'] as Map<String, dynamic>?;

    if (permissions != null && permissions.containsKey(forMemberId)) {
      return List<String>.from(permissions[forMemberId]);
    }
    return [];
  }

  @override
  Future<void> updateSharedCategories({
    required String forMemberId,
    required List<String> categories,
  }) async {
    final currentUser = auth.currentUser;
    if (currentUser == null) throw Exception('User not logged in');

    await firestore.collection('users').doc(currentUser.uid).set({
      'sharingPermissions': {forMemberId: categories},
    }, SetOptions(merge: true));
  }
}
