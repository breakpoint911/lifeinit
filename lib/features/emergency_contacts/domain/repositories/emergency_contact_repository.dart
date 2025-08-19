import '../entities/emergency_contact.dart';

abstract class EmergencyContactRepository {
  Stream<List<EmergencyContact>> getContacts();
  Future<void> addContact(EmergencyContact contact);
  Future<void> deleteContact(String contactId);
}
