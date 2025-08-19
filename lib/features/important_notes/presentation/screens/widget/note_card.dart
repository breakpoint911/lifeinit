import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
<<<<<<< HEAD
=======

>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
import '../../../domain/entities/important_notes.dart';

class NoteCard extends StatelessWidget {
  final ImportantNote note;
  final VoidCallback onTap;
<<<<<<< HEAD

  const NoteCard({Key? key, required this.note, required this.onTap})
    : super(key: key);
=======
  final VoidCallback onDelete;

  const NoteCard({
    Key? key,
    required this.note,
    required this.onTap,
    required this.onDelete,
  }) : super(key: key);
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        onTap: onTap,
        title: Text(
          note.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Updated: ${DateFormat.yMMMd().add_jm().format(note.lastUpdated)}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
<<<<<<< HEAD
=======
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.red),
          onPressed: () {
            showDialog(
              context: context,
              builder:
                  (context) => AlertDialog(
                    title: const Text('Delete Note?'),
                    content: const Text(
                      'Are you sure you want to delete this note?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          onDelete();
                          Navigator.of(context).pop();
                        },
                        child: const Text(
                          'Delete',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
            );
          },
        ),
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
      ),
    );
  }
}
