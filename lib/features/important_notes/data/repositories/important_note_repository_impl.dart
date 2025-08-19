<<<<<<< HEAD
import '../../../shared/services/deletion_service.dart';
=======
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
import '../../domain/entities/important_notes.dart';
import '../../domain/repositories/important_note_repository.dart';
import '../datasources/important_note_remote_datasource.dart';
import '../models/important_note_model.dart';

class ImportantNoteRepositoryImpl implements ImportantNoteRepository {
  final ImportantNoteRemoteDataSource remoteDataSource;
<<<<<<< HEAD
  final DeletionService deletionService; // Add the service as a dependency

  ImportantNoteRepositoryImpl({
    required this.remoteDataSource,
    required this.deletionService, // Require it in the constructor
  });
=======

  ImportantNoteRepositoryImpl(this.remoteDataSource);
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13

  @override
  Stream<List<ImportantNote>> getNotes() => remoteDataSource.getNotes();

  @override
  Future<void> addOrUpdateNote(ImportantNote note) {
    final model = ImportantNoteModel(
      id: note.id,
      title: note.title,
      content: note.content,
      lastUpdated: note.lastUpdated,
    );
    return remoteDataSource.addOrUpdateNote(model);
  }

  @override
<<<<<<< HEAD
  Future<void> deleteNote(String noteId) {
    // Use the generic service to perform the deletion
    return deletionService.deleteItem(
      collectionName: 'important_notes',
      documentId: noteId,
      // No fileUrls for this feature
    );
  }
=======
  Future<void> deleteNote(String id) => remoteDataSource.deleteNote(id);
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
}
