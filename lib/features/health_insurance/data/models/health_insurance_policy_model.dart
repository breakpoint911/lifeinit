import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/health_insurance_policy.dart';

class HealthInsurancePolicyModel extends HealthInsurancePolicy {
  HealthInsurancePolicyModel({
    required String id,
    required String providerName,
    required String policyNumber,
    required DateTime expiryDate,
    required double sumInsured,
    String? documentUrl,
  }) : super(
         id: id,
         providerName: providerName,
         policyNumber: policyNumber,
         expiryDate: expiryDate,
         sumInsured: sumInsured,
         documentUrl: documentUrl,
       );

  factory HealthInsurancePolicyModel.fromMap(
    String id,
    Map<String, dynamic> map,
  ) {
    return HealthInsurancePolicyModel(
      id: id,
      providerName: map['providerName'],
      policyNumber: map['policyNumber'],
      expiryDate: (map['expiryDate'] as Timestamp).toDate(),
      sumInsured: map['sumInsured'],
      documentUrl: map['documentUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'providerName': providerName,
      'policyNumber': policyNumber,
      'expiryDate': Timestamp.fromDate(expiryDate),
      'sumInsured': sumInsured,
      'documentUrl': documentUrl,
    };
  }
}
