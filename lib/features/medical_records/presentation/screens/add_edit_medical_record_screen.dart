import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/medical_report.dart';
import '../../domain/repositories/medical_record_repository.dart';

class AddEditMedicalRecordScreen extends StatefulWidget {
  final MedicalRecordRepository repository;
  const AddEditMedicalRecordScreen({Key? key, required this.repository})
    : super(key: key);

  @override
  _AddEditMedicalRecordScreenState createState() =>
      _AddEditMedicalRecordScreenState();
}

class _AddEditMedicalRecordScreenState
    extends State<AddEditMedicalRecordScreen> {
  final _formKey = GlobalKey<FormState>();
  String _recordType = 'Prescription';
  String _recordName = '';
  String _notes = '';
  DateTime? _recordDate;
  File? _pickedFile;
  bool _isLoading = false;

  final List<String> _recordTypes = [
    'Prescription',
    'Blood Report',
    'X-Ray',
    'Vaccination Record',
    'Other',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Add Medical Record',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0284c7), Color(0xFF22d3ee)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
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
                    title: 'Record Details',
                    child: Column(
                      children: [
                        DropdownButtonFormField<String>(
                          value: _recordType,
                          items:
                              _recordTypes
                                  .map(
                                    (type) => DropdownMenuItem(
                                      value: type,
                                      child: Text(type),
                                    ),
                                  )
                                  .toList(),
                          onChanged:
                              (value) => setState(() => _recordType = value!),
                          decoration: _inputDecoration(
                            'Record Type',
                            Icons.article_outlined,
                          ),
                          dropdownColor: Colors.cyan[800],
                          style: const TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Record Name (e.g., Annual Checkup)',
                            Icons.edit_note,
                          ),
                          validator:
                              (v) => v!.isEmpty ? 'Please enter a name' : null,
                          onChanged: (v) => _recordName = v,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          readOnly: true,
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Record Date',
                            Icons.calendar_today_outlined,
                          ),
                          controller: TextEditingController(
                            text:
                                _recordDate == null
                                    ? ''
                                    : DateFormat(
                                      'dd MMM yyyy',
                                    ).format(_recordDate!),
                          ),
                          onTap: _pickRecordDate,
                          validator:
                              (v) =>
                                  _recordDate == null
                                      ? 'Please select a date'
                                      : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Notes (Optional)',
                            Icons.notes,
                          ),
                          maxLines: 3,
                          onChanged: (v) => _notes = v,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildFormSection(
                    context,
                    title: 'Document Upload',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (_pickedFile != null)
                          ListTile(
                            leading: const Icon(
                              Icons.file_present_rounded,
                              color: Colors.white,
                            ),
                            title: Text(
                              _pickedFile!.path.split('/').last,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white),
                            ),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.close,
                                color: Colors.redAccent,
                              ),
                              onPressed:
                                  () => setState(() => _pickedFile = null),
                            ),
                          ),
                        if (_pickedFile == null)
                          OutlinedButton.icon(
                            onPressed: _pickFile,
                            icon: const Icon(
                              Icons.attach_file,
                              color: Colors.white,
                            ),
                            label: const Text(
                              'Upload Document',
                              style: TextStyle(color: Colors.white),
                            ),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              textStyle: const TextStyle(fontSize: 16),
                              side: BorderSide(
                                color: Colors.white.withOpacity(0.5),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: _isLoading ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF0284c7),
                    ),
                    child:
                        _isLoading
                            ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                color: Color(0xFF0284c7),
                              ),
                            )
                            : const Text(
                              'Save Record',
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

  void _pickRecordDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (date != null) setState(() => _recordDate = date);
  }

  void _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png'],
    );
    if (result != null) {
      setState(() => _pickedFile = File(result.files.single.path!));
    }
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final newRecord = MedicalRecord(
          id: const Uuid().v4(),
          recordType: _recordType,
          recordName: _recordName,
          recordDate: _recordDate!,
          notes: _notes,
        );
        await widget.repository.addMedicalRecord(newRecord, _pickedFile);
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
