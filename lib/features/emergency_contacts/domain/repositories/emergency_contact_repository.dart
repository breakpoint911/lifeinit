import '../entities/emergency_contact.dart';

abstract class EmergencyContactRepository {
  Stream<List<EmergencyContact>> getContacts();
  Future<void> addContact(EmergencyContact contact);
<<<<<<< HEAD
  Future<void> deleteContact(String contactId);
}
=======
  Future<void> deleteContact(String id);
}
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
