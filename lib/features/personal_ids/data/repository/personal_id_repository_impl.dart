import 'dart:io';
import '../../../shared/services/deletion_service.dart';
import '../../domain/entities/personal_id.dart';
import '../../domain/repositories/personal_id_repository.dart';
import '../datasource/personal_id_remote_datasource.dart';
import '../model/personal_id_model.dart';

class PersonalIdRepositoryImpl implements PersonalIdRepository {
  final PersonalIdRemoteDataSource remoteDataSource;
  final DeletionService deletionService; // Add the service as a dependency

  PersonalIdRepositoryImpl({
    required this.remoteDataSource,
    required this.deletionService, // Require it in the constructor
  });

  @override
  Stream<List<PersonalId>> getPersonalIds() =>
      remoteDataSource.getPersonalIds();

  @override
  Future<void> addPersonalId(PersonalId personalId, File document) {
    final model = PersonalIdModel(
      id: personalId.id,
      idType: personalId.idType,
      idNumber: personalId.idNumber,
    );
    return remoteDataSource.addPersonalId(model, document);
  }

  @override
  Future<void> deletePersonalId(PersonalId personalId) {
    // Use the generic service to perform the deletion
    return deletionService.deleteItem(
      collectionName: 'personal_ids',
      documentId: personalId.id,
      fileUrls: [personalId.documentUrl],
    );
  }
}
