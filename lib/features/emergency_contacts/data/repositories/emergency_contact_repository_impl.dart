import '../../domain/entities/emergency_contact.dart';
import '../../domain/repositories/emergency_contact_repository.dart';
import '../datasources/emergency_contact_remote_datasource.dart';
import '../models/emergency_contact_model.dart';

class EmergencyContactRepositoryImpl implements EmergencyContactRepository {
  final EmergencyContactRemoteDataSource remoteDataSource;

  EmergencyContactRepositoryImpl(this.remoteDataSource);

  @override
  Stream<List<EmergencyContact>> getContacts() =>
      remoteDataSource.getContacts();

  @override
  Future<void> addContact(EmergencyContact contact) {
    final model = EmergencyContactModel(
      id: contact.id,
      name: contact.name,
      phoneNumber: contact.phoneNumber,
      relationship: contact.relationship,
    );
    return remoteDataSource.addContact(model);
  }

  @override
  Future<void> deleteContact(String id) => remoteDataSource.deleteContact(id);
}
