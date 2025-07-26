import 'dart:io';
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
      appBar: AppBar(title: const Text('Add Vehicle')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Vehicle Name (e.g., My Honda City)',
                ),
                validator: (v) => v!.isEmpty ? 'Required' : null,
                onChanged: (v) => _vehicleName = v,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Registration Number (e.g., KA01AB1234)',
                ),
                validator: (v) => v!.isEmpty ? 'Required' : null,
                onChanged: (v) => _regNumber = v,
              ),
              const Divider(height: 32),
              _buildDocumentSection(
                'Registration Certificate (RC)',
                _rcExpiry,
                (date) => setState(() => _rcExpiry = date),
                _rcFile,
                () async => _rcFile = await _pickFile(),
              ),
              const Divider(height: 32),
              _buildDocumentSection(
                'Insurance',
                _insuranceExpiry,
                (date) => setState(() => _insuranceExpiry = date),
                _insuranceFile,
                () async => _insuranceFile = await _pickFile(),
              ),
              const Divider(height: 32),
              _buildDocumentSection(
                'Emission (PUC)',
                _pucExpiry,
                (date) => setState(() => _pucExpiry = date),
                _pucFile,
                () async => _pucFile = await _pickFile(),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isLoading ? null : _submit,
                child:
                    _isLoading
                        ? const CircularProgressIndicator()
                        : const Text('Save Vehicle'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDocumentSection(
    String title,
    DateTime? expiryDate,
    Function(DateTime) onDatePicked,
    File? file,
    Function onFilePicked,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        TextFormField(
          readOnly: true,
          decoration: InputDecoration(
            labelText: 'Expiry Date',
            suffixIcon: const Icon(Icons.calendar_today),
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
        OutlinedButton.icon(
          onPressed: () async {
            await onFilePicked();
            setState(() {}); // To update the UI and show the file name
          },
          icon: const Icon(Icons.attach_file),
          label: Text(file == null ? 'Upload Document' : 'File Selected'),
        ),
        if (file != null) Text(file.path.split('/').last),
      ],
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
