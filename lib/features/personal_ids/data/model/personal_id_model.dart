import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/personal_id.dart';

class PersonalIdModel extends PersonalId {
  PersonalIdModel({
    required String id,
    required String idType,
    required String idNumber,
    String? documentUrl,
    String? fileName,
  }) : super(
         id: id,
         idType: idType,
         idNumber: idNumber,
         documentUrl: documentUrl,
         fileName: fileName,
       );

  factory PersonalIdModel.fromMap(String id, Map<String, dynamic> map) {
    return PersonalIdModel(
      id: id,
      idType: map['idType'],
      idNumber: map['idNumber'],
      documentUrl: map['documentUrl'],
      fileName: map['fileName'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'idType': idType,
      'idNumber': idNumber,
      'documentUrl': documentUrl,
      'fileName': fileName,
    };
  }

  PersonalIdModel copyWith({String? documentUrl, String? fileName}) {
    return PersonalIdModel(
      id: id,
      idType: idType,
      idNumber: idNumber,
      documentUrl: documentUrl ?? this.documentUrl,
      fileName: fileName ?? this.fileName,
    );
  }
}
