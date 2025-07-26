class Property {
  final String id;
  final String propertyNickname;
  final String propertyType; // e.g., 'Apartment', 'Independent House'
  final String address;

  // Documents
  final String? saleDeedUrl;
  final String? propertyTaxReceiptUrl;
  final String? homeInsuranceUrl;

  // Utilities
  final String? electricityProvider;
  final String? electricityConsumerNumber;
  final String? waterProvider;
  final String? waterConnectionId;
  final String? gasProvider;
  final String? gasConsumerId;

  Property({
    required this.id,
    required this.propertyNickname,
    required this.propertyType,
    required this.address,
    this.saleDeedUrl,
    this.propertyTaxReceiptUrl,
    this.homeInsuranceUrl,
    this.electricityProvider,
    this.electricityConsumerNumber,
    this.waterProvider,
    this.waterConnectionId,
    this.gasProvider,
    this.gasConsumerId,
  });
}
