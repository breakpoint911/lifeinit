import 'package:flutter/material.dart';
import '../../domain/entities/family_member.dart';
import '../../domain/repositories/family_repository.dart';

class PermissionsScreen extends StatefulWidget {
  final FamilyRepository repository;
  final FamilyMember member;

  const PermissionsScreen({
    Key? key,
    required this.repository,
    required this.member,
  }) : super(key: key);

  @override
  _PermissionsScreenState createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  late Future<List<String>> _sharedCategoriesFuture;
  List<String> _selectedCategoryKeys = [];

  // Using programmatic keys for logic and a map for display names. This is much more robust.
  final Map<String, String> _allCategories = {
    'health_insurance': 'Health Insurance',
    'life_insurance': 'Life Insurance',
    'vehicle_docs': 'Vehicle Docs',
    'personal_ids': 'Personal IDs',
    'medical_records': 'Medical Records',
    'property': 'Property',
    'land': 'Land',
    'debts': 'Debts',
    'investment': 'Investment',
    'important_notes': 'Important Notes',
  };

  @override
  void initState() {
    super.initState();
    _loadSharedCategories();
  }

  void _loadSharedCategories() {
    _sharedCategoriesFuture = widget.repository.getSharedCategories(
      forMemberId: widget.member.uid,
    );
    _sharedCategoriesFuture.then((categoryKeys) {
      if (mounted) {
        setState(() {
          _selectedCategoryKeys = categoryKeys;
        });
      }
    });
  }

  void _onCategoryToggle(bool? value, String categoryKey) {
    setState(() {
      if (value == true) {
        _selectedCategoryKeys.add(categoryKey);
      } else {
        _selectedCategoryKeys.remove(categoryKey);
      }
    });
  }

  Future<void> _savePermissions() async {
    try {
      await widget.repository.updateSharedCategories(
        forMemberId: widget.member.uid,
        categories: _selectedCategoryKeys,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Permissions updated successfully!')),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted)
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sharing with ${widget.member.name}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _savePermissions,
            tooltip: 'Save Permissions',
          ),
        ],
      ),
      body: FutureBuilder<List<String>>(
        future: _sharedCategoriesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          return ListView.builder(
            itemCount: _allCategories.length,
            itemBuilder: (context, index) {
              final categoryKey = _allCategories.keys.elementAt(index);
              final categoryName = _allCategories[categoryKey]!;
              final isSelected = _selectedCategoryKeys.contains(categoryKey);
              return SwitchListTile(
                title: Text(categoryName),
                value: isSelected,
                onChanged:
                    (bool? value) => _onCategoryToggle(value, categoryKey),
                activeColor: Theme.of(context).primaryColor,
              );
            },
          );
        },
      ),
    );
  }
}
