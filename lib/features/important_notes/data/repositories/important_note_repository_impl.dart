import '../../domain/entities/important_notes.dart';
import '../../domain/repositories/important_note_repository.dart';
import '../datasources/important_note_remote_datasource.dart';
import '../models/important_note_model.dart';

class ImportantNoteRepositoryImpl implements ImportantNoteRepository {
  final ImportantNoteRemoteDataSource remoteDataSource;

  ImportantNoteRepositoryImpl(this.remoteDataSource);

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
  Future<void> deleteNote(String id) => remoteDataSource.deleteNote(id);
}
