import '../../domain/entities/family_member.dart';
import '../../domain/entities/family_invite.dart';
import '../../domain/repositories/family_repository.dart';
import '../datasources/family_remote_datasource.dart';

class FamilyRepositoryImpl implements FamilyRepository {
  final FamilyRemoteDataSource remoteDataSource;
  FamilyRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> inviteMember({
    required String email,
    required String relationship,
  }) => remoteDataSource.inviteMember(email: email, relationship: relationship);

  @override
  Stream<List<FamilyMember>> getFamilyMembers() =>
      remoteDataSource.getFamilyMembers();

  @override
  Future<void> processNewUserRegistration({
    required String userId,
    required String userName,
    required String userEmail,
  }) => remoteDataSource.processNewUserRegistration(
    userId: userId,
    userName: userName,
    userEmail: userEmail,
  );

  @override
  Stream<FamilyInvite?> getPendingInvite() =>
      remoteDataSource.getPendingInvite();

  @override
  Future<void> acceptInvite(String inviterId) =>
      remoteDataSource.acceptInvite(inviterId);

  @override
  Future<void> declineInvite() => remoteDataSource.declineInvite();

  @override
  Future<List<String>> getSharedCategories({required String forMemberId}) =>
      remoteDataSource.getSharedCategories(forMemberId: forMemberId);

  @override
  Future<void> updateSharedCategories({
    required String forMemberId,
    required List<String> categories,
  }) => remoteDataSource.updateSharedCategories(
    forMemberId: forMemberId,
    categories: categories,
  );
}
