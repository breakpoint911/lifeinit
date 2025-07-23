import 'package:file_picker/file_picker.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/health_insurance_policy.dart';
import '../../domain/repositories/health_insurance_repository.dart';
import 'dart:io';
import 'package:flutter/material.dart';

class AddPolicyForm extends StatefulWidget {
  final HealthInsuranceRepository repository;
  const AddPolicyForm({Key? key, required this.repository}) : super(key: key);

  @override
  _AddPolicyFormState createState() => _AddPolicyFormState();
}

class _AddPolicyFormState extends State<AddPolicyForm> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedProvider;
  DateTime? _selectedExpiryDate;
  File? _selectedFile;
  final _policyNumberController = TextEditingController();
  final _sumInsuredController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Add New Policy',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 20),
                FutureBuilder<List<String>>(
                  future: widget.repository.getInsuranceProviders(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData)
                      return const CircularProgressIndicator();
                    return DropdownButtonFormField<String>(
                      value: _selectedProvider,
                      items:
                          snapshot.data!
                              .map(
                                (provider) => DropdownMenuItem(
                                  value: provider,
                                  child: Text(provider),
                                ),
                              )
                              .toList(),
                      onChanged:
                          (value) => setState(() => _selectedProvider = value),
                      decoration: const InputDecoration(
                        labelText: 'Insurance Provider',
                      ),
                      validator:
                          (value) =>
                              value == null ? 'Please select a provider' : null,
                    );
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _policyNumberController,
                  decoration: const InputDecoration(labelText: 'Policy Number'),
                  validator:
                      (value) =>
                          value!.isEmpty
                              ? 'Please enter a policy number'
                              : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _sumInsuredController,
                  decoration: const InputDecoration(labelText: 'Sum Insured'),
                  keyboardType: TextInputType.number,
                  validator:
                      (value) =>
                          value!.isEmpty
                              ? 'Please enter the sum insured'
                              : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: 'Expiry Date',
                    suffixIcon: const Icon(Icons.calendar_today),
                  ),
                  onTap: _pickExpiryDate,
                  controller: TextEditingController(
                    text:
                        _selectedExpiryDate == null
                            ? ''
                            : DateFormat(
                              'dd/MM/yyyy',
                            ).format(_selectedExpiryDate!),
                  ),
                  validator:
                      (value) =>
                          _selectedExpiryDate == null
                              ? 'Please select an expiry date'
                              : null,
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: _pickFile,
                  icon: const Icon(Icons.attach_file),
                  label: Text(
                    _selectedFile == null
                        ? 'Upload Document'
                        : 'File Selected!',
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _isLoading ? null : _submit,
                  child:
                      _isLoading
                          ? const CircularProgressIndicator()
                          : const Text('Add Policy'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _pickExpiryDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      setState(() => _selectedExpiryDate = pickedDate);
    }
  }

  void _pickFile() async {
    final result = await FilePicker.platform.pickFiles();
    if (result != null) {
      setState(() => _selectedFile = File(result.files.single.path!));
    }
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final newPolicy = HealthInsurancePolicy(
          id: const Uuid().v4(), // Generate a unique ID
          providerName: _selectedProvider!,
          policyNumber: _policyNumberController.text,
          sumInsured: double.parse(_sumInsuredController.text),
          expiryDate: _selectedExpiryDate!,
        );
        await widget.repository.addHealthPolicy(newPolicy, _selectedFile);
        Navigator.pop(context); // Close the bottom sheet
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to add policy: $e')));
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }
}
