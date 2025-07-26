import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/property.dart';
import '../../domain/repositories/property_repository.dart';

class AddEditPropertyScreen extends StatefulWidget {
  final PropertyRepository repository;
  const AddEditPropertyScreen({Key? key, required this.repository})
    : super(key: key);

  @override
  _AddEditPropertyScreenState createState() => _AddEditPropertyScreenState();
}

class _AddEditPropertyScreenState extends State<AddEditPropertyScreen> {
  final _formKey = GlobalKey<FormState>();
  String _nickname = '', _address = '';
  String _propertyType = 'Apartment';
  String _elecProvider = '',
      _elecNumber = '',
      _waterProvider = '',
      _waterNumber = '',
      _gasProvider = '',
      _gasNumber = '';
  File? _saleDeedFile, _taxFile, _insuranceFile;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Property')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Property Details',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Property Nickname',
                ),
                validator: (v) => v!.isEmpty ? 'Required' : null,
                onChanged: (v) => _nickname = v,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _propertyType,
                items:
                    ['Apartment', 'Independent House', 'Villa', 'Plot']
                        .map(
                          (type) =>
                              DropdownMenuItem(value: type, child: Text(type)),
                        )
                        .toList(),
                onChanged: (value) => setState(() => _propertyType = value!),
                decoration: const InputDecoration(labelText: 'Property Type'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Full Address'),
                maxLines: 3,
                validator: (v) => v!.isEmpty ? 'Required' : null,
                onChanged: (v) => _address = v,
              ),
              const Divider(height: 32),
              Text(
                'Utilities (Optional)',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Electricity Provider',
                ),
                onChanged: (v) => _elecProvider = v,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Electricity Consumer Number',
                ),
                onChanged: (v) => _elecNumber = v,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Water Provider'),
                onChanged: (v) => _waterProvider = v,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Water Connection ID',
                ),
                onChanged: (v) => _waterNumber = v,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Gas Provider'),
                onChanged: (v) => _gasProvider = v,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Gas Consumer ID'),
                onChanged: (v) => _gasNumber = v,
              ),
              const Divider(height: 32),
              Text(
                'Documents (Optional)',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              _buildFilePicker(
                'Sale Deed',
                _saleDeedFile,
                () async => _saleDeedFile = await _pickFile(),
              ),
              const SizedBox(height: 16),
              _buildFilePicker(
                'Latest Property Tax Receipt',
                _taxFile,
                () async => _taxFile = await _pickFile(),
              ),
              const SizedBox(height: 16),
              _buildFilePicker(
                'Home Insurance',
                _insuranceFile,
                () async => _insuranceFile = await _pickFile(),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isLoading ? null : _submit,
                child:
                    _isLoading
                        ? const CircularProgressIndicator()
                        : const Text('Save Property'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilePicker(String title, File? file, Function onFilePicked) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () async {
            await onFilePicked();
            setState(() {});
          },
          icon: const Icon(Icons.attach_file),
          label: Text(file == null ? 'Upload Document' : 'File Selected!'),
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
        final newProperty = Property(
          id: const Uuid().v4(),
          propertyNickname: _nickname,
          propertyType: _propertyType,
          address: _address,
          electricityProvider: _elecProvider,
          electricityConsumerNumber: _elecNumber,
          waterProvider: _waterProvider,
          waterConnectionId: _waterNumber,
          gasProvider: _gasProvider,
          gasConsumerId: _gasNumber,
        );
        await widget.repository.addProperty(
          newProperty,
          saleDeedFile: _saleDeedFile,
          taxReceiptFile: _taxFile,
          insuranceFile: _insuranceFile,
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
