import 'package:flutter/material.dart';
import 'package:personal_vault/features/important_notes/presentation/screens/widget/note_card.dart';
import '../../../shared/presentation/widgets/deletable_card.dart';
import '../../domain/entities/important_notes.dart';
import '../../domain/repositories/important_note_repository.dart';
import 'add_edit_important_note_screen.dart';

class ImportantNoteListScreen extends StatelessWidget {
  final ImportantNoteRepository repository;
  const ImportantNoteListScreen({Key? key, required this.repository})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Important Notes')),
      body: StreamBuilder<List<ImportantNote>>(
        stream: repository.getNotes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('No notes found. Tap + to add one!'),
            );
          }
          final notes = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];
              // Use the new reusable DeletableCard widget
              return DeletableCard(
                itemKey: note.id,
                confirmationTitle: 'Delete Note?',
                confirmationContent:
                    'Are you sure you want to permanently delete this note?',
                onDelete: () => repository.deleteNote(note.id),
                child: NoteCard(
                  note: note,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (_) => AddEditImportantNoteScreen(
                              repository: repository,
                              note: note,
                            ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (_) => AddEditImportantNoteScreen(repository: repository),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
