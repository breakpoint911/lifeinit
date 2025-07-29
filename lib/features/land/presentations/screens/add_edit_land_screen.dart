import 'dart:io';
import '../../domain/entities/land.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:uuid/uuid.dart';

import '../../domain/repositories/land_repositories.dart';

class AddEditLandScreen extends StatefulWidget {
  final LandRepository repository;
  const AddEditLandScreen({Key? key, required this.repository})
    : super(key: key);

  @override
  _AddEditLandScreenState createState() => _AddEditLandScreenState();
}

class _AddEditLandScreenState extends State<AddEditLandScreen> {
  final _formKey = GlobalKey<FormState>();
  String _nickname = '', _surveyNumber = '', _location = '';
  double? _totalArea;
  String _areaUnit = 'Acres';
  String _zoningType = 'Agricultural';
  File? _saleDeedFile, _taxFile, _sketchFile, _ecFile;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Land Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Land Details',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Land Nickname'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
                onChanged: (v) => _nickname = v,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Survey / Plot Number',
                ),
                validator: (v) => v!.isEmpty ? 'Required' : null,
                onChanged: (v) => _surveyNumber = v,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Location (Village, Taluk)',
                ),
                validator: (v) => v!.isEmpty ? 'Required' : null,
                onChanged: (v) => _location = v,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Total Area',
                      ),
                      keyboardType: TextInputType.number,
                      validator: (v) => v!.isEmpty ? 'Required' : null,
                      onChanged: (v) => _totalArea = double.tryParse(v),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _areaUnit,
                      items:
                          ['Acres', 'Cents', 'Square Feet', 'Hectares']
                              .map(
                                (unit) => DropdownMenuItem(
                                  value: unit,
                                  child: Text(unit),
                                ),
                              )
                              .toList(),
                      onChanged: (value) => setState(() => _areaUnit = value!),
                      decoration: const InputDecoration(labelText: 'Unit'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _zoningType,
                items:
                    ['Agricultural', 'Residential', 'Commercial', 'Industrial']
                        .map(
                          (type) =>
                              DropdownMenuItem(value: type, child: Text(type)),
                        )
                        .toList(),
                onChanged: (value) => setState(() => _zoningType = value!),
                decoration: const InputDecoration(labelText: 'Zoning Type'),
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
                'Latest Land Tax Receipt',
                _taxFile,
                () async => _taxFile = await _pickFile(),
              ),
              const SizedBox(height: 16),
              _buildFilePicker(
                'Survey Sketch / Map',
                _sketchFile,
                () async => _sketchFile = await _pickFile(),
              ),
              const SizedBox(height: 16),
              _buildFilePicker(
                'Encumbrance Certificate (EC)',
                _ecFile,
                () async => _ecFile = await _pickFile(),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isLoading ? null : _submit,
                child:
                    _isLoading
                        ? const CircularProgressIndicator()
                        : const Text('Save Land Details'),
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
        final newLand = Land(
          id: const Uuid().v4(),
          landNickname: _nickname,
          surveyNumber: _surveyNumber,
          location: _location,
          totalArea: _totalArea!,
          areaUnit: _areaUnit,
          zoningType: _zoningType,
        );
        await widget.repository.addLand(
          newLand,
          saleDeedFile: _saleDeedFile,
          taxReceiptFile: _taxFile,
          surveySketchFile: _sketchFile,
          ecFile: _ecFile,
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
