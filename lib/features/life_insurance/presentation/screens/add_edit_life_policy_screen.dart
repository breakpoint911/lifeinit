import 'dart:io';
import 'dart:ui';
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
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Add Life Policy',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0072ff), Color(0xFF00c6ff)],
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
                  // Policy Details Card
                  _buildFormSection(
                    context,
                    title: 'Policy Details',
                    child: Column(
                      children: [
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Provider Name',
                            Icons.business_outlined,
                          ),
                          onChanged: (value) => _providerName = value,
                          validator:
                              (value) =>
                                  value!.isEmpty
                                      ? 'Please enter a provider name'
                                      : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Policy Number',
                            Icons.confirmation_number_outlined,
                          ),
                          onChanged: (value) => _policyNumber = value,
                          validator:
                              (value) =>
                                  value!.isEmpty
                                      ? 'Please enter a policy number'
                                      : null,
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          value: _policyType,
                          items:
                              [
                                    'Term',
                                    'Endowment',
                                    'ULIP',
                                    'Money Back',
                                    'Whole Life',
                                  ]
                                  .map(
                                    (type) => DropdownMenuItem(
                                      value: type,
                                      child: Text(type),
                                    ),
                                  )
                                  .toList(),
                          onChanged:
                              (value) => setState(() => _policyType = value!),
                          decoration: _inputDecoration(
                            'Policy Type',
                            Icons.article_outlined,
                          ),
                          dropdownColor: Colors.blue[800],
                          style: const TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Sum Assured (₹)',
                            Icons.money_outlined,
                          ),
                          keyboardType: TextInputType.number,
                          onChanged:
                              (value) => _sumAssured = double.tryParse(value),
                          validator:
                              (value) =>
                                  value!.isEmpty
                                      ? 'Please enter the sum assured'
                                      : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Nominee Name',
                            Icons.person_outline,
                          ),
                          onChanged: (value) => _nominee = value,
                          validator:
                              (value) =>
                                  value!.isEmpty
                                      ? 'Please enter the nominee name'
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
                          controller: TextEditingController(
                            text:
                                _expiryDate == null
                                    ? ''
                                    : DateFormat(
                                      'dd MMM yyyy',
                                    ).format(_expiryDate!),
                          ),
                          onTap: _pickExpiryDate,
                          validator:
                              (value) =>
                                  _expiryDate == null
                                      ? 'Please select an expiry date'
                                      : null,
                        ),
                        const SizedBox(height: 16),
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
                      foregroundColor: const Color(0xFF0072FF),
                    ),
                    child:
                        _isLoading
                            ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                color: Color(0xFF0072FF),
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
