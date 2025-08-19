<<<<<<< HEAD
import '../../../shared/services/deletion_service.dart';
=======
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
import '../../domain/entities/emergency_contact.dart';
import '../../domain/repositories/emergency_contact_repository.dart';
import '../datasources/emergency_contact_remote_datasource.dart';
import '../models/emergency_contact_model.dart';

class EmergencyContactRepositoryImpl implements EmergencyContactRepository {
  final EmergencyContactRemoteDataSource remoteDataSource;
<<<<<<< HEAD
  final DeletionService deletionService; // Add the service as a dependency

  EmergencyContactRepositoryImpl({
    required this.remoteDataSource,
    required this.deletionService, // Require it in the constructor
  });
=======

  EmergencyContactRepositoryImpl(this.remoteDataSource);
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13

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
<<<<<<< HEAD
  Future<void> deleteContact(String contactId) {
    // Use the generic service to perform the deletion
    return deletionService.deleteItem(
      collectionName: 'emergency_contacts',
      documentId: contactId,
      // No fileUrls for this feature
    );
  }
=======
  Future<void> deleteContact(String id) => remoteDataSource.deleteContact(id);
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
}
