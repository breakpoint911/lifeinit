import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/personal_id.dart';
import '../../domain/repositories/personal_id_repository.dart';

class AddEditPersonalIdScreen extends StatefulWidget {
  final PersonalIdRepository repository;
  const AddEditPersonalIdScreen({Key? key, required this.repository})
    : super(key: key);

  @override
  _AddEditPersonalIdScreenState createState() =>
      _AddEditPersonalIdScreenState();
}

class _AddEditPersonalIdScreenState extends State<AddEditPersonalIdScreen> {
  final _formKey = GlobalKey<FormState>();
  String _idType = 'Aadhaar Card';
  String _idNumber = '';
  File? _pickedFile;
  bool _isLoading = false;
  final ImagePicker _picker = ImagePicker();

  final List<String> _idTypes = [
    'Aadhaar Card',
    'PAN Card',
    'Voter ID',
    'Driving License',
    'Passport',
    'Ration Card',
    'Other',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Personal ID')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                value: _idType,
                items:
                    _idTypes
                        .map(
                          (type) =>
                              DropdownMenuItem(value: type, child: Text(type)),
                        )
                        .toList(),
                onChanged: (value) => setState(() => _idType = value!),
                decoration: const InputDecoration(labelText: 'ID Type'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'ID Number'),
                validator:
                    (v) => v!.isEmpty ? 'Please enter the ID number' : null,
                onChanged: (v) => _idNumber = v,
              ),
              const SizedBox(height: 24),
              _buildFilePicker(),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isLoading ? null : _submit,
                child:
                    _isLoading
                        ? const CircularProgressIndicator()
                        : const Text('Save ID'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Document Image/PDF',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        if (_pickedFile != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(
              _pickedFile!,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        if (_pickedFile != null) const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            OutlinedButton.icon(
              onPressed: () => _pickImage(ImageSource.camera),
              icon: const Icon(Icons.camera_alt_outlined),
              label: const Text('Camera'),
            ),
            OutlinedButton.icon(
              onPressed: () => _pickImage(ImageSource.gallery),
              icon: const Icon(Icons.photo_library_outlined),
              label: const Text('Gallery'),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final pickedXFile = await _picker.pickImage(source: source);
    if (pickedXFile != null) {
      setState(() => _pickedFile = File(pickedXFile.path));
    }
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      if (_pickedFile == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a document image.')),
        );
        return;
      }
      setState(() => _isLoading = true);
      try {
        final newId = PersonalId(
          id: const Uuid().v4(),
          idType: _idType,
          idNumber: _idNumber,
        );
        await widget.repository.addPersonalId(newId, _pickedFile!);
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
}
