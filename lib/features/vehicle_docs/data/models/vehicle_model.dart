import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/vehicle.dart';

class VehicleModel extends Vehicle {
  VehicleModel({
    required String id,
    required String vehicleName,
    required String registrationNumber,
    DateTime? rcExpiryDate,
    String? rcDocumentUrl,
    DateTime? insuranceExpiryDate,
    String? insuranceDocumentUrl,
    DateTime? pucExpiryDate,
    String? pucDocumentUrl,
  }) : super(
         id: id,
         vehicleName: vehicleName,
         registrationNumber: registrationNumber,
         rcExpiryDate: rcExpiryDate,
         rcDocumentUrl: rcDocumentUrl,
         insuranceExpiryDate: insuranceExpiryDate,
         insuranceDocumentUrl: insuranceDocumentUrl,
         pucExpiryDate: pucExpiryDate,
         pucDocumentUrl: pucDocumentUrl,
       );

  factory VehicleModel.fromMap(String id, Map<String, dynamic> map) {
    return VehicleModel(
      id: id,
      vehicleName: map['vehicleName'],
      registrationNumber: map['registrationNumber'],
      rcExpiryDate:
          map['rcExpiryDate'] != null
              ? (map['rcExpiryDate'] as Timestamp).toDate()
              : null,
      rcDocumentUrl: map['rcDocumentUrl'],
      insuranceExpiryDate:
          map['insuranceExpiryDate'] != null
              ? (map['insuranceExpiryDate'] as Timestamp).toDate()
              : null,
      insuranceDocumentUrl: map['insuranceDocumentUrl'],
      pucExpiryDate:
          map['pucExpiryDate'] != null
              ? (map['pucExpiryDate'] as Timestamp).toDate()
              : null,
      pucDocumentUrl: map['pucDocumentUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'vehicleName': vehicleName,
      'registrationNumber': registrationNumber,
      'rcExpiryDate':
          rcExpiryDate != null ? Timestamp.fromDate(rcExpiryDate!) : null,
      'rcDocumentUrl': rcDocumentUrl,
      'insuranceExpiryDate':
          insuranceExpiryDate != null
              ? Timestamp.fromDate(insuranceExpiryDate!)
              : null,
      'insuranceDocumentUrl': insuranceDocumentUrl,
      'pucExpiryDate':
          pucExpiryDate != null ? Timestamp.fromDate(pucExpiryDate!) : null,
      'pucDocumentUrl': pucDocumentUrl,
    };
  }

  VehicleModel copyWith({
    String? rcDocumentUrl,
    String? insuranceDocumentUrl,
    String? pucDocumentUrl,
  }) {
    return VehicleModel(
      id: id,
      vehicleName: vehicleName,
      registrationNumber: registrationNumber,
      rcExpiryDate: rcExpiryDate,
      rcDocumentUrl: rcDocumentUrl ?? this.rcDocumentUrl,
      insuranceExpiryDate: insuranceExpiryDate,
      insuranceDocumentUrl: insuranceDocumentUrl ?? this.insuranceDocumentUrl,
      pucExpiryDate: pucExpiryDate,
      pucDocumentUrl: pucDocumentUrl ?? this.pucDocumentUrl,
    );
  }
}
