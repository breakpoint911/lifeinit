class MedicalRecord {
  final String id;
  final String recordType; // e.g., "Blood Report", "Prescription"
  final String recordName; // e.g., "Annual Checkup 2024"
  final DateTime recordDate;
  final String? documentUrl;
  final String? notes;

  MedicalRecord({
    required this.id,
    required this.recordType,
    required this.recordName,
    required this.recordDate,
    this.documentUrl,
    this.notes,
  });
}
