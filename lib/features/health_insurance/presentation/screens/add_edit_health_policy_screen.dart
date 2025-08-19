import 'dart:ui';

import 'package:file_picker/file_picker.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/health_insurance_policy.dart';
import '../../domain/entities/health_insurance_provider.dart';
import '../../domain/repositories/health_insurance_repository.dart';
import 'dart:io';
import 'package:flutter/material.dart';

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
  DateTime? _selectedExpiryDate;
  File? _selectedFile;
  final _policyNumberController = TextEditingController();
  final _sumInsuredController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The body is now a single container with the gradient
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.purpleAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        // We use a CustomScrollView to correctly handle the layout with a transparent AppBar
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              title: const Text(
                'Add Health Policy',
                style: TextStyle(color: Colors.white),
              ),
              backgroundColor: Colors.transparent,
              elevation: 0,
              iconTheme: const IconThemeData(color: Colors.white),
              pinned: true,
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 20),
                      // Policy Details Card
                      _buildFormSection(
                        context,
                        title: 'Policy Details',
                        child: Column(
                          children: [
                            FutureBuilder<List<HealthInsuranceProvider>>(
                              future: widget.repository.getProviders(),
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return const Center(
                                    child: CircularProgressIndicator(),
                                  );
                                }
                                if (!snapshot.hasData ||
                                    snapshot.data!.isEmpty) {
                                  return const Text(
                                    "No providers found.",
                                    style: TextStyle(color: Colors.white),
                                  );
                                }

                                return DropdownButtonFormField<
                                  HealthInsuranceProvider
                                >(
                                  value: _selectedProvider,
                                  hint: const Text(
                                    'Select Provider',
                                    style: TextStyle(color: Colors.white70),
                                  ),
                                  items:
                                      snapshot.data!.map((provider) {
                                        return DropdownMenuItem(
                                          value: provider,
                                          child: Text(provider.name),
                                        );
                                      }).toList(),
                                  onChanged:
                                      (value) => setState(
                                        () => _selectedProvider = value,
                                      ),
                                  validator:
                                      (value) =>
                                          value == null
                                              ? 'Please select a provider'
                                              : null,
                                  decoration: _inputDecoration(
                                    'Provider',
                                    Icons.business_outlined,
                                  ),
                                  dropdownColor: Colors.deepPurple[400],
                                  style: const TextStyle(color: Colors.white),
                                );
                              },
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _policyNumberController,
                              style: const TextStyle(color: Colors.white),
                              decoration: _inputDecoration(
                                'Policy Number',
                                Icons.confirmation_number_outlined,
                              ),
                              validator:
                                  (value) =>
                                      value!.isEmpty
                                          ? 'Please enter a policy number'
                                          : null,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _sumInsuredController,
                              style: const TextStyle(color: Colors.white),
                              decoration: _inputDecoration(
                                'Sum Insured (₹)',
                                Icons.money_outlined,
                              ),
                              keyboardType: TextInputType.number,
                              validator:
                                  (value) =>
                                      value!.isEmpty
                                          ? 'Please enter the sum insured'
                                          : null,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Document Upload Card
                      _buildFormSection(
                        context,
                        title: 'Document Upload',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            TextFormField(
                              readOnly: true,
                              style: const TextStyle(color: Colors.white),
                              decoration: _inputDecoration(
                                'Expiry Date',
                                Icons.calendar_today_outlined,
                              ),
                              onTap: _pickExpiryDate,
                              controller: TextEditingController(
                                text:
                                    _selectedExpiryDate == null
                                        ? ''
                                        : DateFormat(
                                          'dd MMM yyyy',
                                        ).format(_selectedExpiryDate!),
                              ),
                              validator:
                                  (value) =>
                                      _selectedExpiryDate == null
                                          ? 'Please select an expiry date'
                                          : null,
                            ),
                            const SizedBox(height: 16),
                            if (_selectedFile != null)
                              ListTile(
                                leading: const Icon(
                                  Icons.file_present_rounded,
                                  color: Colors.white,
                                ),
                                title: Text(
                                  _selectedFile!.path.split('/').last,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(color: Colors.white),
                                ),
                                trailing: IconButton(
                                  icon: const Icon(
                                    Icons.close,
                                    color: Colors.redAccent,
                                  ),
                                  onPressed:
                                      () =>
                                          setState(() => _selectedFile = null),
                                ),
                              ),
                            if (_selectedFile == null)
                              OutlinedButton.icon(
                                onPressed: _pickFile,
                                icon: const Icon(
                                  Icons.attach_file,
                                  color: Colors.white,
                                ),
                                label: const Text(
                                  'Upload Policy Document',
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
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
                          foregroundColor: Colors.deepPurple,
                        ),
                        child:
                            _isLoading
                                ? const SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(
                                    color: Colors.deepPurple,
                                  ),
                                )
                                : const Text(
                                  'Save Policy',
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
          ],
        ),
      ),
    );
  }

  // Helper method to create a consistent card UI for form sections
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

  // Helper method for consistent text field styling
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
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png'],
    );
    if (result != null) {
      setState(() => _selectedFile = File(result.files.single.path!));
    }
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final newPolicy = HealthInsurancePolicy(
          id: const Uuid().v4(),
          providerName: _selectedProvider!.name,
          policyNumber: _policyNumberController.text,
          sumInsured: double.parse(_sumInsuredController.text),
          expiryDate: _selectedExpiryDate!,
        );
        await widget.repository.addHealthPolicy(newPolicy, _selectedFile);
        if (mounted) Navigator.of(context).pop();
      } catch (e) {
        if (mounted)
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Failed to add policy: $e')));
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }
}
