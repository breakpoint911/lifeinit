import 'dart:io';
import '../../../shared/services/deletion_service.dart';
import '../../domain/entities/land.dart';
import '../../domain/repositories/land_repositories.dart';
import '../datasources/land_remote_datasource.dart';
import '../models/land_model.dart';

class LandRepositoryImpl implements LandRepository {
  final LandRemoteDataSource remoteDataSource;
  final DeletionService deletionService; // Add the service as a dependency

  LandRepositoryImpl({
    required this.remoteDataSource,
    required this.deletionService, // Require it in the constructor
  });

  @override
  Stream<List<Land>> getLands() => remoteDataSource.getLands();

  @override
  Future<void> addLand(
    Land land, {
    File? saleDeedFile,
    File? taxReceiptFile,
    File? surveySketchFile,
    File? ecFile,
  }) {
    final model = LandModel(
      id: land.id,
      landNickname: land.landNickname,
      surveyNumber: land.surveyNumber,
      location: land.location,
      totalArea: land.totalArea,
      areaUnit: land.areaUnit,
      zoningType: land.zoningType,
    );
    return remoteDataSource.addLand(
      model,
      saleDeedFile: saleDeedFile,
      taxReceiptFile: taxReceiptFile,
      surveySketchFile: surveySketchFile,
      ecFile: ecFile,
    );
  }

  @override
  Future<void> deleteLand(Land land) {
    // Use the generic service to perform the deletion
    return deletionService.deleteItem(
      collectionName: 'lands',
      documentId: land.id,
      // Pass all possible file URLs to ensure they are all deleted
      fileUrls: [
        land.saleDeedUrl,
        land.landTaxReceiptUrl,
        land.surveySketchUrl,
        land.ecUrl,
      ],
    );
  }
}
