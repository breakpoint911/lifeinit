import 'dart:io';
import '../entities/medical_report.dart';

abstract class MedicalRecordRepository {
  Stream<List<MedicalRecord>> getMedicalRecords();
  Future<void> addMedicalRecord(MedicalRecord record, File? document);
  Future<void> deleteMedicalRecord(MedicalRecord record);
}
