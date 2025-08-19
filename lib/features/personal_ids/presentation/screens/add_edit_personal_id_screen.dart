import 'dart:io';
import 'dart:ui';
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
    // This corrected layout uses a Stack to ensure the background fills the screen
    // and the form scrolls correctly on top of it.
    return Stack(
      children: [
        // Layer 1: The Gradient Background
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF10b981), Color(0xFF34d399)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        // Layer 2: The Scaffold with the form
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: const Text(
              'Add Personal ID',
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: const IconThemeData(color: Colors.white),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 20),
                    _buildFormSection(
                      context,
                      title: 'ID Details',
                      child: Column(
                        children: [
                          DropdownButtonFormField<String>(
                            value: _idType,
                            items:
                                _idTypes
                                    .map(
                                      (type) => DropdownMenuItem(
                                        value: type,
                                        child: Text(type),
                                      ),
                                    )
                                    .toList(),
                            onChanged:
                                (value) => setState(() => _idType = value!),
                            decoration: _inputDecoration(
                              'ID Type',
                              Icons.badge_outlined,
                            ),
                            dropdownColor: Colors.teal[700],
                            style: const TextStyle(color: Colors.white),
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            style: const TextStyle(color: Colors.white),
                            decoration: _inputDecoration(
                              'ID Number',
                              Icons.pin,
                            ),
                            validator:
                                (v) =>
                                    v!.isEmpty
                                        ? 'Please enter the ID number'
                                        : null,
                            onChanged: (v) => _idNumber = v,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildFormSection(
                      context,
                      title: 'Document Upload',
                      child: _buildFilePicker(),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: _isLoading ? null : _submit,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF10b981),
                      ),
                      child:
                          _isLoading
                              ? const SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  color: Color(0xFF10b981),
                                ),
                              )
                              : const Text(
                                'Save ID',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFormSection(
    BuildContext context, {
    required String title,
    required Widget child,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              child,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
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
        if (_pickedFile != null) const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _pickImage(ImageSource.camera),
                icon: const Icon(
                  Icons.camera_alt_outlined,
                  color: Colors.white,
                ),
                label: const Text(
                  'Camera',
                  style: TextStyle(color: Colors.white),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white.withOpacity(0.5)),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _pickImage(ImageSource.gallery),
                icon: const Icon(
                  Icons.photo_library_outlined,
                  color: Colors.white,
                ),
                label: const Text(
                  'Gallery',
                  style: TextStyle(color: Colors.white),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white.withOpacity(0.5)),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      prefixIcon: Icon(icon, color: Colors.white70),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.white),
      ),
      filled: true,
      fillColor: Colors.white.withOpacity(0.1),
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
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Error: $e')));
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }
}
