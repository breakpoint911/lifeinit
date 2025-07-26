import 'dart:io';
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
      appBar: AppBar(title: const Text('Add Medical Record')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                value: _recordType,
                items:
                    _recordTypes
                        .map(
                          (type) =>
                              DropdownMenuItem(value: type, child: Text(type)),
                        )
                        .toList(),
                onChanged: (value) => setState(() => _recordType = value!),
                decoration: const InputDecoration(labelText: 'Record Type'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Record Name (e.g., Annual Checkup)',
                ),
                validator: (v) => v!.isEmpty ? 'Please enter a name' : null,
                onChanged: (v) => _recordName = v,
              ),
              const SizedBox(height: 16),
              TextFormField(
                readOnly: true,
                decoration: InputDecoration(
                  labelText: 'Record Date',
                  suffixIcon: const Icon(Icons.calendar_today),
                ),
                controller: TextEditingController(
                  text:
                      _recordDate == null
                          ? ''
                          : DateFormat('dd MMM yyyy').format(_recordDate!),
                ),
                onTap: _pickRecordDate,
                validator:
                    (v) => _recordDate == null ? 'Please select a date' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Notes (Optional)',
                ),
                maxLines: 3,
                onChanged: (v) => _notes = v,
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: _pickFile,
                icon: const Icon(Icons.attach_file),
                label: Text(
                  _pickedFile == null ? 'Upload Document' : 'File Selected!',
                ),
              ),
              if (_pickedFile != null) Text(_pickedFile!.path.split('/').last),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isLoading ? null : _submit,
                child:
                    _isLoading
                        ? const CircularProgressIndicator()
                        : const Text('Save Record'),
              ),
            ],
          ),
        ),
      ),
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
    if (result != null)
      setState(() => _pickedFile = File(result.files.single.path!));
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
