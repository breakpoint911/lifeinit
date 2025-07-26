class PersonalId {
  final String id;
  final String idType; // e.g., "Aadhaar", "PAN Card"
  final String idNumber;
  final String? documentUrl;
  final String? fileName;

  PersonalId({
    required this.id,
    required this.idType,
    required this.idNumber,
    this.documentUrl,
    this.fileName,
  });
}