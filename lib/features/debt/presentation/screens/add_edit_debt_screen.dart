import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/debt.dart';
import '../../domain/repositories/debt_repository.dart';

class AddEditDebtScreen extends StatefulWidget {
  final DebtRepository repository;
  const AddEditDebtScreen({Key? key, required this.repository})
    : super(key: key);

  @override
  _AddEditDebtScreenState createState() => _AddEditDebtScreenState();
}

class _AddEditDebtScreenState extends State<AddEditDebtScreen> {
  final _formKey = GlobalKey<FormState>();
  String _nickname = '', _lenderName = '', _accountNumber = '';
  String _debtType = 'Personal Loan';
  double? _outstandingAmount, _emiAmount;
  int? _dueDate;
  File? _documentFile;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Add Debt/Liability',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4b6cb7), Color(0xFF182848)],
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
                    title: 'Debt Details',
                    child: Column(
                      children: [
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Debt Nickname',
                            Icons.label_important_outline,
                          ),
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                          onChanged: (v) => _nickname = v,
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          value: _debtType,
                          items:
                              [
                                    'Personal Loan',
                                    'Home Loan',
                                    'Car Loan',
                                    'Credit Card Debt',
                                    'Other',
                                  ]
                                  .map(
                                    (type) => DropdownMenuItem(
                                      value: type,
                                      child: Text(type),
                                    ),
                                  )
                                  .toList(),
                          onChanged:
                              (value) => setState(() => _debtType = value!),
                          decoration: _inputDecoration(
                            'Debt Type',
                            Icons.category_outlined,
                          ),
                          dropdownColor: const Color(0xFF182848),
                          style: const TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Lender Name (e.g., HDFC Bank)',
                            Icons.business_outlined,
                          ),
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                          onChanged: (v) => _lenderName = v,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Loan/Card Account Number',
                            Icons.pin,
                          ),
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                          onChanged: (v) => _accountNumber = v,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Outstanding Amount (₹)',
                            Icons.money_off,
                          ),
                          keyboardType: TextInputType.number,
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                          onChanged:
                              (v) => _outstandingAmount = double.tryParse(v),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'EMI / Minimum Payment (₹)',
                            Icons.payment,
                          ),
                          keyboardType: TextInputType.number,
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                          onChanged: (v) => _emiAmount = double.tryParse(v),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Due Date (Day of Month)',
                            Icons.calendar_today_outlined,
                          ),
                          keyboardType: TextInputType.number,
                          validator: (v) {
                            if (v!.isEmpty) return 'Required';
                            final day = int.tryParse(v);
                            if (day == null || day < 1 || day > 31)
                              return 'Enter a valid day (1-31)';
                            return null;
                          },
                          onChanged: (v) => _dueDate = int.tryParse(v),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildFormSection(
                    context,
                    title: 'Document Upload (Optional)',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (_documentFile != null)
                          ListTile(
                            leading: const Icon(
                              Icons.file_present_rounded,
                              color: Colors.white,
                            ),
                            title: Text(
                              _documentFile!.path.split('/').last,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white),
                            ),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.close,
                                color: Colors.redAccent,
                              ),
                              onPressed:
                                  () => setState(() => _documentFile = null),
                            ),
                          ),
                        if (_documentFile == null)
                          OutlinedButton.icon(
                            onPressed: _pickFile,
                            icon: const Icon(
                              Icons.attach_file,
                              color: Colors.white,
                            ),
                            label: const Text(
                              'Upload Statement',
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
                      foregroundColor: const Color(0xFF182848),
                    ),
                    child:
                        _isLoading
                            ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                color: Color(0xFF182848),
                              ),
                            )
                            : const Text(
                              'Save Debt',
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

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png'],
    );
    if (result != null) {
      setState(() => _documentFile = File(result.files.single.path!));
    }
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final newDebt = Debt(
          id: const Uuid().v4(),
          nickname: _nickname,
          debtType: _debtType,
          lenderName: _lenderName,
          accountNumber: _accountNumber,
          outstandingAmount: _outstandingAmount!,
          emiAmount: _emiAmount!,
          dueDate: _dueDate!,
        );
        await widget.repository.addDebt(newDebt, documentFile: _documentFile);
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
