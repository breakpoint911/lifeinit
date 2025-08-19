import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/important_notes.dart';
import '../../domain/repositories/important_note_repository.dart';

class AddEditImportantNoteScreen extends StatefulWidget {
  final ImportantNoteRepository repository;
  final ImportantNote? note; // If note is passed, we are editing

  const AddEditImportantNoteScreen({
    Key? key,
    required this.repository,
    this.note,
  }) : super(key: key);

  @override
  _AddEditImportantNoteScreenState createState() =>
      _AddEditImportantNoteScreenState();
}

class _AddEditImportantNoteScreenState
    extends State<AddEditImportantNoteScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _contentController = TextEditingController(
      text: widget.note?.content ?? '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final note = ImportantNote(
          id: widget.note?.id ?? const Uuid().v4(),
          title: _titleController.text,
          content: _contentController.text,
          lastUpdated: DateTime.now(),
        );
        await widget.repository.addOrUpdateNote(note);
        if (mounted) Navigator.of(context).pop();
      } catch (e) {
        if (mounted)
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Error: $e')));
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? 'Add Note' : 'Edit Note'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _isLoading ? null : _submit,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.isEmpty ? 'Title cannot be empty' : null,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: TextFormField(
                  controller: _contentController,
                  decoration: const InputDecoration(
                    labelText: 'Content',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                  maxLines: null, // Allows for multiline input
                  expands: true,
                  textAlignVertical: TextAlignVertical.top,
                  validator:
                      (v) => v!.isEmpty ? 'Content cannot be empty' : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
