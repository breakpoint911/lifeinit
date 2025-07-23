class LifeInsurancePolicy {
  final String id;
  final String providerName;
  final String policyNumber;
  final String policyType; // e.g., 'Term', 'Endowment'
  final double sumAssured;
  final String nominee;
  final DateTime expiryDate;
  final String? documentUrl;

  LifeInsurancePolicy({
    required this.id,
    required this.providerName,
    required this.policyNumber,
    required this.policyType,
    required this.sumAssured,
    required this.nominee,
    required this.expiryDate,
    this.documentUrl,
  });
}
