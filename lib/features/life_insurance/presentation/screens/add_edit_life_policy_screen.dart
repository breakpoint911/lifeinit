import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/life_insurance_policy.dart';
import '../../domain/repositories/life_insurance_repository.dart';

class AddEditLifePolicyScreen extends StatefulWidget {
  final LifeInsuranceRepository repository;

  const AddEditLifePolicyScreen({Key? key, required this.repository})
    : super(key: key);

  @override
  _AddEditLifePolicyScreenState createState() =>
      _AddEditLifePolicyScreenState();
}

class _AddEditLifePolicyScreenState extends State<AddEditLifePolicyScreen> {
  final _formKey = GlobalKey<FormState>();
  String _providerName = '';
  String _policyNumber = '';
  String _policyType = 'Term'; // Default value
  double? _sumAssured;
  String _nominee = '';
  DateTime? _expiryDate;
  File? _pickedFile;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Life Policy')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Provider Name'),
                onChanged: (value) => _providerName = value,
                validator:
                    (value) =>
                        value!.isEmpty ? 'Please enter a provider name' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Policy Number'),
                onChanged: (value) => _policyNumber = value,
                validator:
                    (value) =>
                        value!.isEmpty ? 'Please enter a policy number' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _policyType,
                items:
                    ['Term', 'Endowment', 'ULIP', 'Money Back', 'Whole Life']
                        .map(
                          (type) =>
                              DropdownMenuItem(value: type, child: Text(type)),
                        )
                        .toList(),
                onChanged: (value) => setState(() => _policyType = value!),
                decoration: const InputDecoration(labelText: 'Policy Type'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Sum Assured (₹)'),
                keyboardType: TextInputType.number,
                onChanged: (value) => _sumAssured = double.tryParse(value),
                validator:
                    (value) =>
                        value!.isEmpty ? 'Please enter the sum assured' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Nominee Name'),
                onChanged: (value) => _nominee = value,
                validator:
                    (value) =>
                        value!.isEmpty ? 'Please enter the nominee name' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                readOnly: true,
                decoration: InputDecoration(
                  labelText: 'Expiry Date',
                  suffixIcon: const Icon(Icons.calendar_today),
                ),
                controller: TextEditingController(
                  text:
                      _expiryDate == null
                          ? ''
                          : DateFormat('dd MMM yyyy').format(_expiryDate!),
                ),
                onTap: _pickExpiryDate,
                validator:
                    (value) =>
                        _expiryDate == null
                            ? 'Please select an expiry date'
                            : null,
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: _pickFile,
                icon: const Icon(Icons.attach_file),
                label: Text(
                  _pickedFile == null ? 'Upload Document' : 'File Selected',
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isLoading ? null : _submit,
                child:
                    _isLoading
                        ? const CircularProgressIndicator()
                        : const Text('Save Policy'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _pickExpiryDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (date != null) setState(() => _expiryDate = date);
  }

  void _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (result != null)
      setState(() => _pickedFile = File(result.files.single.path!));
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final newPolicy = LifeInsurancePolicy(
          id: const Uuid().v4(),
          providerName: _providerName,
          policyNumber: _policyNumber,
          policyType: _policyType,
          sumAssured: _sumAssured!,
          nominee: _nominee,
          expiryDate: _expiryDate!,
        );
        await widget.repository.addPolicy(newPolicy, _pickedFile);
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
