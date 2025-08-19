import '../../domain/entities/family_member.dart';

class FamilyMemberModel extends FamilyMember {
  FamilyMemberModel({
    required String uid,
    required String name,
    required String email,
    required String relationship,
  }) : super(uid: uid, name: name, email: email, relationship: relationship);

  factory FamilyMemberModel.fromMap(String uid, Map<String, dynamic> map) {
    return FamilyMemberModel(
      uid: uid,
      name: map['name'] ?? 'No Name',
      email: map['email'] ?? 'No Email',
      relationship: map['relationship'] ?? 'Unknown',
    );
  }
}
