class Vehicle {
  final String id;
  final String vehicleName; // e.g., "My Honda City"
  final String registrationNumber;

  // RC Details
  final DateTime? rcExpiryDate;
  final String? rcDocumentUrl;

  // Insurance Details
  final DateTime? insuranceExpiryDate;
  final String? insuranceDocumentUrl;

  // Emission (PUC) Details
  final DateTime? pucExpiryDate;
  final String? pucDocumentUrl;

  Vehicle({
    required this.id,
    required this.vehicleName,
    required this.registrationNumber,
    this.rcExpiryDate,
    this.rcDocumentUrl,
    this.insuranceExpiryDate,
    this.insuranceDocumentUrl,
    this.pucExpiryDate,
    this.pucDocumentUrl,
  });
}
