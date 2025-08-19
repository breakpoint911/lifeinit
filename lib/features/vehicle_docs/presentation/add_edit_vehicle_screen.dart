import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import '../domain/entities/vehicle.dart';
import '../domain/repositories/vehicle_repository.dart';

class AddEditVehicleScreen extends StatefulWidget {
  final VehicleRepository repository;
  const AddEditVehicleScreen({Key? key, required this.repository})
    : super(key: key);

  @override
  _AddEditVehicleScreenState createState() => _AddEditVehicleScreenState();
}

class _AddEditVehicleScreenState extends State<AddEditVehicleScreen> {
  final _formKey = GlobalKey<FormState>();
  String _vehicleName = '';
  String _regNumber = '';
  DateTime? _rcExpiry, _insuranceExpiry, _pucExpiry;
  File? _rcFile, _insuranceFile, _pucFile;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Add Vehicle', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFf472b6), Color(0xFFf9a8d4)],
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
                    title: 'Vehicle Details',
                    child: Column(
                      children: [
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Vehicle Name (e.g., My Honda City)',
                            Icons.directions_car_filled,
                          ),
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                          onChanged: (v) => _vehicleName = v,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Registration Number (e.g., KA01AB1234)',
                            Icons.pin,
                          ),
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                          onChanged: (v) => _regNumber = v,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildFormSection(
                    context,
                    title: 'Registration Certificate (RC)',
                    child: _buildDocumentInputs(
                      expiryDate: _rcExpiry,
                      onDatePicked: (date) => setState(() => _rcExpiry = date),
                      file: _rcFile,
                      onFilePicked: () async {
                        final file = await _pickFile();
                        setState(() => _rcFile = file);
                      },
                      onFileRemoved: () => setState(() => _rcFile = null),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildFormSection(
                    context,
                    title: 'Insurance',
                    child: _buildDocumentInputs(
                      expiryDate: _insuranceExpiry,
                      onDatePicked:
                          (date) => setState(() => _insuranceExpiry = date),
                      file: _insuranceFile,
                      onFilePicked: () async {
                        final file = await _pickFile();
                        setState(() => _insuranceFile = file);
                      },
                      onFileRemoved:
                          () => setState(() => _insuranceFile = null),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildFormSection(
                    context,
                    title: 'Emission (PUC)',
                    child: _buildDocumentInputs(
                      expiryDate: _pucExpiry,
                      onDatePicked: (date) => setState(() => _pucExpiry = date),
                      file: _pucFile,
                      onFilePicked: () async {
                        final file = await _pickFile();
                        setState(() => _pucFile = file);
                      },
                      onFileRemoved: () => setState(() => _pucFile = null),
                    ),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: _isLoading ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFFf472b6),
                    ),
                    child:
                        _isLoading
                            ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                color: Color(0xFFf472b6),
                              ),
                            )
                            : const Text(
                              'Save Vehicle',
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

  Widget _buildDocumentInputs({
    required DateTime? expiryDate,
    required Function(DateTime) onDatePicked,
    required File? file,
    required Function onFilePicked,
    required Function onFileRemoved,
  }) {
    return Column(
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
                expiryDate == null
                    ? ''
                    : DateFormat('dd MMM yyyy').format(expiryDate),
          ),
          onTap: () async {
            final date = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2100),
            );
            if (date != null) onDatePicked(date);
          },
        ),
        const SizedBox(height: 16),
        if (file != null)
          ListTile(
            leading: const Icon(
              Icons.file_present_rounded,
              color: Colors.white,
            ),
            title: Text(
              file.path.split('/').last,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.close, color: Colors.redAccent),
              onPressed: () => onFileRemoved(),
            ),
          ),
        if (file == null)
          OutlinedButton.icon(
            onPressed: () async => await onFilePicked(),
            icon: const Icon(Icons.attach_file, color: Colors.white),
            label: const Text(
              'Upload Document',
              style: TextStyle(color: Colors.white),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
              textStyle: const TextStyle(fontSize: 16),
              side: BorderSide(color: Colors.white.withOpacity(0.5)),
            ),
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

  Future<File?> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png'],
    );
    if (result != null) return File(result.files.single.path!);
    return null;
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final newVehicle = Vehicle(
          id: const Uuid().v4(),
          vehicleName: _vehicleName,
          registrationNumber: _regNumber,
          rcExpiryDate: _rcExpiry,
          insuranceExpiryDate: _insuranceExpiry,
          pucExpiryDate: _pucExpiry,
        );
        await widget.repository.addVehicle(
          newVehicle,
          rcFile: _rcFile,
          insuranceFile: _insuranceFile,
          pucFile: _pucFile,
        );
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
