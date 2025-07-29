import 'dart:io';
import '../../domain/entities/land.dart';
import '../../domain/repositories/land_repositories.dart';
import '../datasources/land_remote_datasource.dart';
import '../models/land_model.dart';

class LandRepositoryImpl implements LandRepository {
  final LandRemoteDataSource remoteDataSource;

  LandRepositoryImpl(this.remoteDataSource);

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
}
