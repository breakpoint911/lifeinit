import 'package:flutter/material.dart';

class DeletableCard extends StatelessWidget {
  final String itemKey;
  final Widget child;
  final Future<void> Function() onDelete;
  final String confirmationTitle;
  final String confirmationContent;

  const DeletableCard({
    Key? key,
    required this.itemKey,
    required this.child,
    required this.onDelete,
    this.confirmationTitle = 'Delete Item?',
    this.confirmationContent =
        'Are you sure you want to permanently delete this item and its documents?',
  }) : super(key: key);

  Future<bool> _showDeleteConfirmationDialog(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          builder:
              (context) => AlertDialog(
                title: Text(confirmationTitle),
                content: Text(confirmationContent),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: const Text(
                      'Delete',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
        ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(itemKey),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) => _showDeleteConfirmationDialog(context),
      onDismissed: (_) async {
        await onDelete();
        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Item deleted')));
        }
      },
      background: Container(
        padding: const EdgeInsets.only(right: 20.0),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: child,
    );
  }
}
