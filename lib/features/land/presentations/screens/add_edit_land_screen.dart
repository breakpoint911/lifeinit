import 'dart:io';
<<<<<<< HEAD
import 'dart:ui';
=======
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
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
<<<<<<< HEAD
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Add Land Details',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF22c55e), Color(0xFF84cc16)],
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
                    title: 'Land Details',
                    child: Column(
                      children: [
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Land Nickname',
                            Icons.landscape_outlined,
                          ),
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                          onChanged: (v) => _nickname = v,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Survey / Plot Number',
                            Icons.pin,
                          ),
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                          onChanged: (v) => _surveyNumber = v,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Location (Village, Taluk)',
                            Icons.location_city_outlined,
                          ),
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                          onChanged: (v) => _location = v,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                style: const TextStyle(color: Colors.white),
                                decoration: _inputDecoration(
                                  'Total Area',
                                  Icons.area_chart_outlined,
                                ),
                                keyboardType: TextInputType.number,
                                validator:
                                    (v) => v!.isEmpty ? 'Required' : null,
                                onChanged:
                                    (v) => _totalArea = double.tryParse(v),
                              ),
                            ),
                            // Corrected: Reduced spacing to prevent overflow
                            const SizedBox(width: 8),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                isExpanded: true,
                                value: _areaUnit,
                                items:
                                    [
                                          'Acres',
                                          'Cents',
                                          'Square Feet',
                                          'Hectares',
                                        ]
                                        .map(
                                          (unit) => DropdownMenuItem(
                                            value: unit,
                                            child: Text(unit),
                                          ),
                                        )
                                        .toList(),
                                onChanged:
                                    (value) =>
                                        setState(() => _areaUnit = value!),
                                decoration: _inputDecoration(
                                  'Unit',
                                  Icons.square_foot,
                                ),
                                dropdownColor: Colors.green[800],
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          value: _zoningType,
                          items:
                              [
                                    'Agricultural',
                                    'Residential',
                                    'Commercial',
                                    'Industrial',
                                  ]
                                  .map(
                                    (type) => DropdownMenuItem(
                                      value: type,
                                      child: Text(type),
                                    ),
                                  )
                                  .toList(),
                          onChanged:
                              (value) => setState(() => _zoningType = value!),
                          decoration: _inputDecoration(
                            'Zoning Type',
                            Icons.category_outlined,
                          ),
                          dropdownColor: Colors.green[800],
                          style: const TextStyle(color: Colors.white),
                          isExpanded: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildFormSection(
                    context,
                    title: 'Documents (Optional)',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildFilePicker(
                          'Sale Deed',
                          _saleDeedFile,
                          (file) => setState(() => _saleDeedFile = file),
                        ),
                        const SizedBox(height: 16),
                        _buildFilePicker(
                          'Latest Land Tax Receipt',
                          _taxFile,
                          (file) => setState(() => _taxFile = file),
                        ),
                        const SizedBox(height: 16),
                        _buildFilePicker(
                          'Survey Sketch / Map',
                          _sketchFile,
                          (file) => setState(() => _sketchFile = file),
                        ),
                        const SizedBox(height: 16),
                        _buildFilePicker(
                          'Encumbrance Certificate (EC)',
                          _ecFile,
                          (file) => setState(() => _ecFile = file),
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
                      foregroundColor: Colors.green[800],
                    ),
                    child:
                        _isLoading
                            ? SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                color: Colors.green[800],
                              ),
                            )
                            : const Text(
                              'Save Land Details',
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
=======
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
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
            ],
          ),
        ),
      ),
    );
  }

<<<<<<< HEAD
  Widget _buildFilePicker(
    String title,
    File? file,
    Function(File?) onFilePicked,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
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
              onPressed: () => onFilePicked(null),
            ),
          ),
        if (file == null)
          OutlinedButton.icon(
            onPressed: () async {
              final pickedFile = await _pickFile();
              onFilePicked(pickedFile);
            },
            icon: const Icon(Icons.attach_file, color: Colors.white),
            label: Text(title, style: const TextStyle(color: Colors.white)),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
              textStyle: const TextStyle(fontSize: 16),
              side: BorderSide(color: Colors.white.withOpacity(0.5)),
            ),
          ),
=======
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
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
      ],
    );
  }

<<<<<<< HEAD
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

=======
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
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
<<<<<<< HEAD
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Error: $e')));
        }
=======
        if (mounted)
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Error: $e')));
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }
}
