import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../domain/entities/shared_category.dart';

class SharedItemCard extends StatelessWidget {
  final SharedItem item;
  const SharedItemCard({Key? key, required this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        item.title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        'Shared by: ${item.sharedBy}\n${item.subtitle ?? ''}',
        style: TextStyle(color: Colors.white.withOpacity(0.8)),
      ),
      isThreeLine: true,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children:
            item.documents.map((doc) {
              return IconButton(
                icon: const Icon(Icons.open_in_new, color: Colors.white),
                tooltip: 'View ${doc.name}',
                onPressed: () async {
                  final url = Uri.parse(doc.url);
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url);
                  }
                },
              );
            }).toList(),
      ),
    );
  }
}
