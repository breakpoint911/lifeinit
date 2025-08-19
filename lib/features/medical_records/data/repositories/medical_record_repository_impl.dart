import 'dart:io';
import '../../../notification/services/notification_service.dart';
import '../../../shared/services/deletion_service.dart';
import '../../domain/entities/medical_report.dart';
import '../../domain/repositories/medical_record_repository.dart';
import '../datasources/medical_record_remote_datasource.dart';
import '../models/medical_record_model.dart';

class MedicalRecordRepositoryImpl implements MedicalRecordRepository {
  final MedicalRecordRemoteDataSource remoteDataSource;
  final DeletionService deletionService; // Add the service as a dependency
  final NotificationService _notificationService = NotificationService();

  MedicalRecordRepositoryImpl({
    required this.remoteDataSource,
    required this.deletionService, // Require it in the constructor
  });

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

  @override
  Future<void> deleteMedicalRecord(MedicalRecord record) async {
    // Use the new generic cancellation function
    await _notificationService.cancelAllScheduledRemindersForItem(record.id);
    // Use the generic service to perform the deletion
    return deletionService.deleteItem(
      collectionName: 'medical_records',
      documentId: record.id,
      fileUrls: [record.documentUrl],
    );
  }
}
