import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/medical_report.dart';

class MedicalRecordModel extends MedicalRecord {
  MedicalRecordModel({
    required String id,
    required String recordType,
    required String recordName,
    required DateTime recordDate,
    String? documentUrl,
    String? notes,
  }) : super(
         id: id,
         recordType: recordType,
         recordName: recordName,
         recordDate: recordDate,
         documentUrl: documentUrl,
         notes: notes,
       );

  factory MedicalRecordModel.fromMap(String id, Map<String, dynamic> map) {
    return MedicalRecordModel(
      id: id,
      recordType: map['recordType'],
      recordName: map['recordName'],
      recordDate: (map['recordDate'] as Timestamp).toDate(),
      documentUrl: map['documentUrl'],
      notes: map['notes'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'recordType': recordType,
      'recordName': recordName,
      'recordDate': Timestamp.fromDate(recordDate),
      'documentUrl': documentUrl,
      'notes': notes,
    };
  }

  MedicalRecordModel copyWith({String? documentUrl}) {
    return MedicalRecordModel(
      id: id,
      recordType: recordType,
      recordName: recordName,
      recordDate: recordDate,
      documentUrl: documentUrl ?? this.documentUrl,
      notes: notes,
    );
  }
}
