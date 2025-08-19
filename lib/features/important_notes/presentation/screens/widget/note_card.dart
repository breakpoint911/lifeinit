import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../domain/entities/important_notes.dart';

class NoteCard extends StatelessWidget {
  final ImportantNote note;
  final VoidCallback onTap;

  const NoteCard({Key? key, required this.note, required this.onTap})
    : super(key: key);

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
      ),
    );
  }
}
