import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/health_insurance_policy.dart';
import '../../domain/entities/health_insurance_provider.dart';
import '../../domain/repositories/health_insurance_repository.dart';

class AddEditHealthPolicyScreen extends StatefulWidget {
  final HealthInsuranceRepository repository;

  const AddEditHealthPolicyScreen({Key? key, required this.repository})
    : super(key: key);

  @override
  _AddEditHealthPolicyScreenState createState() =>
      _AddEditHealthPolicyScreenState();
}

class _AddEditHealthPolicyScreenState extends State<AddEditHealthPolicyScreen> {
  final _formKey = GlobalKey<FormState>();
  HealthInsuranceProvider? _selectedProvider;
  String _policyNumber = '';
  DateTime? _expiryDate;
  double? _sumInsured;
  File? _pickedFile;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Health Policy')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Provider Dropdown
              FutureBuilder<List<HealthInsuranceProvider>>(
                future: widget.repository.getProviders(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData)
                    return const Center(child: CircularProgressIndicator());
                  return DropdownButtonFormField<HealthInsuranceProvider>(
                    value: _selectedProvider,
                    hint: const Text('Select Provider'),
                    items:
                        snapshot.data!.map((provider) {
                          return DropdownMenuItem(
                            value: provider,
                            child: Text(provider.name),
                          );
                        }).toList(),
                    onChanged:
                        (value) => setState(() => _selectedProvider = value),
                    validator:
                        (value) =>
                            value == null ? 'Please select a provider' : null,
                  );
                },
              ),
              const SizedBox(height: 16),
              // Policy Number
              TextFormField(
                decoration: const InputDecoration(labelText: 'Policy Number'),
                onChanged: (value) => _policyNumber = value,
                validator:
                    (value) =>
                        value!.isEmpty ? 'Please enter a policy number' : null,
              ),
              const SizedBox(height: 16),
              // Sum Insured
              TextFormField(
                decoration: const InputDecoration(labelText: 'Sum Insured (₹)'),
                keyboardType: TextInputType.number,
                onChanged: (value) => _sumInsured = double.tryParse(value),
                validator:
                    (value) =>
                        value!.isEmpty ? 'Please enter the sum insured' : null,
              ),
              const SizedBox(height: 16),
              // Expiry Date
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
              // File Picker
              _buildFilePicker(),
              const SizedBox(height: 24),
              // Submit Button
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

  Widget _buildFilePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Policy Document (PDF)',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: _pickFile,
          icon: const Icon(Icons.attach_file),
          label: const Text('Select File'),
        ),
        if (_pickedFile != null)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text('Selected: ${_pickedFile!.path.split('/').last}'),
          ),
      ],
    );
  }

  void _pickExpiryDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (date != null) {
      setState(() => _expiryDate = date);
    }
  }

  void _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (result != null) {
      setState(() => _pickedFile = File(result.files.single.path!));
    }
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      if (_pickedFile == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a policy document.')),
        );
        return;
      }

      setState(() => _isLoading = true);

      try {
        final policyId = const Uuid().v4();

        // 1. Upload document
        final documentUrl = await widget.repository.uploadPolicyDocument(
          _pickedFile!,
          policyId,
        );

        // 2. Create policy object
        final newPolicy = HealthInsurancePolicy(
          id: policyId,
          providerName: _selectedProvider!.name,
          policyNumber: _policyNumber,
          expiryDate: _expiryDate!,
          sumInsured: _sumInsured!,
          documentUrl: documentUrl,
        );

        // 3. Save policy to Firestore
        await widget.repository.addPolicy(newPolicy);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Policy saved successfully!')),
          );
          Navigator.of(context).pop();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Error saving policy: $e')));
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }
}
