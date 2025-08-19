import '../entities/family_member.dart';
import '../entities/family_invite.dart';

abstract class FamilyRepository {
  Future<void> inviteMember({
    required String email,
    required String relationship,
  });
  Stream<List<FamilyMember>> getFamilyMembers();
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
