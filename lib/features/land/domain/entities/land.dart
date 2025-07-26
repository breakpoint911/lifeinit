class Land {
  final String id;
  final String landNickname;
  final String surveyNumber;
  final String location;
  final double totalArea;
  final String areaUnit; // e.g., 'Acres', 'Square Feet'
  final String zoningType; // e.g., 'Residential', 'Agricultural'

  // Documents
  final String? saleDeedUrl;
  final String? landTaxReceiptUrl;
  final String? surveySketchUrl;
  final String? ecUrl; // Encumbrance Certificate

  Land({
    required this.id,
    required this.landNickname,
    required this.surveyNumber,
    required this.location,
    required this.totalArea,
    required this.areaUnit,
    required this.zoningType,
    this.saleDeedUrl,
    this.landTaxReceiptUrl,
    this.surveySketchUrl,
    this.ecUrl,
  });
}
