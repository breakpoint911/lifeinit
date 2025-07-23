import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/life_insurance_policy.dart';

class LifeInsurancePolicyModel extends LifeInsurancePolicy {
  LifeInsurancePolicyModel({
    required String id,
    required String providerName,
    required String policyNumber,
    required String policyType,
    required double sumAssured,
    required String nominee,
    required DateTime expiryDate,
    String? documentUrl,
  }) : super(
         id: id,
         providerName: providerName,
         policyNumber: policyNumber,
         policyType: policyType,
         sumAssured: sumAssured,
         nominee: nominee,
         expiryDate: expiryDate,
         documentUrl: documentUrl,
       );

  factory LifeInsurancePolicyModel.fromMap(
    String id,
    Map<String, dynamic> map,
  ) {
    return LifeInsurancePolicyModel(
      id: id,
      providerName: map['providerName'],
      policyNumber: map['policyNumber'],
      policyType: map['policyType'],
      sumAssured: (map['sumAssured'] as num).toDouble(),
      nominee: map['nominee'],
      expiryDate: (map['expiryDate'] as Timestamp).toDate(),
      documentUrl: map['documentUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'providerName': providerName,
      'policyNumber': policyNumber,
      'policyType': policyType,
      'sumAssured': sumAssured,
      'nominee': nominee,
      'expiryDate': Timestamp.fromDate(expiryDate),
      'documentUrl': documentUrl,
    };
  }

  LifeInsurancePolicyModel copyWith({String? documentUrl}) {
    return LifeInsurancePolicyModel(
      id: id,
      providerName: providerName,
      policyNumber: policyNumber,
      policyType: policyType,
      sumAssured: sumAssured,
      nominee: nominee,
      expiryDate: expiryDate,
      documentUrl: documentUrl ?? this.documentUrl,
    );
  }
}
