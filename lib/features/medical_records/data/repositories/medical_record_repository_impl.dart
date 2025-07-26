import 'dart:io';
import '../../domain/entities/medical_report.dart';
import '../../domain/repositories/medical_record_repository.dart';
import '../datasources/medical_record_remote_datasource.dart';
import '../models/medical_record_model.dart';

class MedicalRecordRepositoryImpl implements MedicalRecordRepository {
  final MedicalRecordRemoteDataSource remoteDataSource;

  MedicalRecordRepositoryImpl(this.remoteDataSource);

  @override
  Stream<List<MedicalRecord>> getMedicalRecords() =>
      remoteDataSource.getMedicalRecords();

  @override
  Future<void> addMedicalRecord(MedicalRecord record, File? document) {
    final model = MedicalRecordModel(
      id: record.id,
      recordType: record.recordType,
      recordName: record.recordName,
      recordDate: record.recordDate,
      notes: record.notes,
      documentUrl: record.documentUrl,
    );
    return remoteDataSource.addMedicalRecord(model, document);
  }
}
