class SharedCategory {
  final String name;
  final List<SharedItem> items;

  SharedCategory({required this.name, required this.items});
}

class SharedItem {
  final String title;
  final String? subtitle;
  final String sharedBy;
  final List<SharedDoc> documents; // Can now hold multiple documents

  SharedItem({
    required this.title,
    this.subtitle,
    required this.sharedBy,
    this.documents = const [],
  });
}

class SharedDoc {
  final String name; // e.g., "RC", "Insurance", "Document"
  final String url;

  SharedDoc({required this.name, required this.url});
}
