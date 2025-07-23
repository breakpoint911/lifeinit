import 'package:cloud_firestore/cloud_firestore.dart';

class HealthInsurancePolicy {
  final String id;
  final String providerName;
  final String policyNumber;
  final DateTime expiryDate;
  final double sumInsured;
  final String? documentUrl;

  HealthInsurancePolicy({
    required this.id,
    required this.providerName,
    required this.policyNumber,
    required this.expiryDate,
    required this.sumInsured,
    this.documentUrl,
  });

  factory HealthInsurancePolicy.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return HealthInsurancePolicy(
      id: doc.id,
      providerName: data['providerName'] ?? '',
      policyNumber: data['policyNumber'] ?? '',
      expiryDate: (data['expiryDate'] as Timestamp).toDate(),
      sumInsured: (data['sumInsured'] as num).toDouble(),
      documentUrl: data['documentUrl'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'providerName': providerName,
      'policyNumber': policyNumber,
      'expiryDate': Timestamp.fromDate(expiryDate),
      'sumInsured': sumInsured,
      'documentUrl': documentUrl,
    };
  }
}
