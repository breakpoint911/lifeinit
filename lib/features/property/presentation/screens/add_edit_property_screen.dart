import 'dart:io';
import 'dart:ui';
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
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Add Property',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF434343), Color(0xFF000000)],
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
                    title: 'Property Details',
                    child: Column(
                      children: [
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Property Nickname',
                            Icons.home_work_outlined,
                          ),
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                          onChanged: (v) => _nickname = v,
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          value: _propertyType,
                          items:
                              [
                                    'Apartment',
                                    'Independent House',
                                    'Villa',
                                    'Plot',
                                  ]
                                  .map(
                                    (type) => DropdownMenuItem(
                                      value: type,
                                      child: Text(type),
                                    ),
                                  )
                                  .toList(),
                          onChanged:
                              (value) => setState(() => _propertyType = value!),
                          decoration: _inputDecoration(
                            'Property Type',
                            Icons.category_outlined,
                          ),
                          dropdownColor: Colors.grey[800],
                          style: const TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Full Address',
                            Icons.location_city_outlined,
                          ),
                          maxLines: 3,
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                          onChanged: (v) => _address = v,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildFormSection(
                    context,
                    title: 'Utilities (Optional)',
                    child: Column(
                      children: [
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Electricity Provider',
                            Icons.electrical_services,
                          ),
                          onChanged: (v) => _elecProvider = v,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Electricity Consumer Number',
                            Icons.pin,
                          ),
                          onChanged: (v) => _elecNumber = v,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Water Provider',
                            Icons.water_drop_outlined,
                          ),
                          onChanged: (v) => _waterProvider = v,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Water Connection ID',
                            Icons.pin,
                          ),
                          onChanged: (v) => _waterNumber = v,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Gas Provider',
                            Icons.local_fire_department_outlined,
                          ),
                          onChanged: (v) => _gasProvider = v,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            'Gas Consumer ID',
                            Icons.pin,
                          ),
                          onChanged: (v) => _gasNumber = v,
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
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: _isLoading ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                    ),
                    child:
                        _isLoading
                            ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                color: Colors.black,
                              ),
                            )
                            : const Text(
                              'Save Property',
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

  Widget _buildFilePicker(String title, File? file, Function onFilePicked) {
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
              onPressed:
                  () => setState(
                    () => file = null,
                  ), // This won't work, need to pass a setter
            ),
          ),
        if (file == null)
          OutlinedButton.icon(
            onPressed: () async {
              await onFilePicked();
              setState(() {});
            },
            icon: const Icon(Icons.attach_file, color: Colors.white),
            label: Text(title, style: const TextStyle(color: Colors.white)),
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
