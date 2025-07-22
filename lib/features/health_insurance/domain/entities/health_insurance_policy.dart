class HealthInsurancePolicy {
  final String id;
  final String providerName;
  final String policyNumber;
  final DateTime expiryDate;
  final double sumInsured;
  final String? documentUrl; // Added to store the uploaded file URL

  HealthInsurancePolicy({
    required this.id,
    required this.providerName,
    required this.policyNumber,
    required this.expiryDate,
    required this.sumInsured,
    this.documentUrl,
  });
}
