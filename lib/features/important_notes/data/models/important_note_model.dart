import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/important_notes.dart';

class ImportantNoteModel extends ImportantNote {
  ImportantNoteModel({
    required String id,
    required String title,
    required String content,
    required DateTime lastUpdated,
  }) : super(id: id, title: title, content: content, lastUpdated: lastUpdated);

  factory ImportantNoteModel.fromMap(String id, Map<String, dynamic> map) {
    return ImportantNoteModel(
      id: id,
      title: map['title'],
      content: map['content'],
      lastUpdated: (map['lastUpdated'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'content': content,
      'lastUpdated': Timestamp.fromDate(lastUpdated),
    };
  }
}
