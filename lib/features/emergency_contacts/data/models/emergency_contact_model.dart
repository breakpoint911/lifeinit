import '../../domain/entities/emergency_contact.dart';

class EmergencyContactModel extends EmergencyContact {
  EmergencyContactModel({
    required String id,
    required String name,
    required String phoneNumber,
    required String relationship,
  }) : super(
         id: id,
         name: name,
         phoneNumber: phoneNumber,
         relationship: relationship,
       );

  factory EmergencyContactModel.fromMap(String id, Map<String, dynamic> map) {
    return EmergencyContactModel(
      id: id,
      name: map['name'],
      phoneNumber: map['phoneNumber'],
      relationship: map['relationship'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phoneNumber': phoneNumber,
      'relationship': relationship,
    };
  }
}
