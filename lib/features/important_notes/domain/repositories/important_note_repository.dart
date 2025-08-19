import '../entities/important_notes.dart';

abstract class ImportantNoteRepository {
  Stream<List<ImportantNote>> getNotes();
  Future<void> addOrUpdateNote(ImportantNote note);
<<<<<<< HEAD
  // Future<void> deleteNote(String id);
  Future<void> deleteNote(String noteId);
=======
  Future<void> deleteNote(String id);
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
}
