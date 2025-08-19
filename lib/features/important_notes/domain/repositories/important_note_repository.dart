import '../entities/important_notes.dart';

abstract class ImportantNoteRepository {
  Stream<List<ImportantNote>> getNotes();
  Future<void> addOrUpdateNote(ImportantNote note);
  // Future<void> deleteNote(String id);
  Future<void> deleteNote(String noteId);
}
