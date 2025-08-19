import 'dart:io';
import '../../shared/services/deletion_service.dart';
import '../data/datasources/vehicle_remote_datasource.dart';
import '../data/models/vehicle_model.dart';
import '../domain/entities/vehicle.dart';
import '../domain/repositories/vehicle_repository.dart';

class VehicleRepositoryImpl implements VehicleRepository {
  final VehicleRemoteDataSource remoteDataSource;
  final DeletionService deletionService; // Add the service as a dependency

  VehicleRepositoryImpl({
    required this.remoteDataSource,
    required this.deletionService, // Require it in the constructor
  });

  @override
  Stream<List<Vehicle>> getVehicles() => remoteDataSource.getVehicles();

  @override
  Future<void> addVehicle(
    Vehicle vehicle, {
    File? rcFile,
    File? insuranceFile,
    File? pucFile,
  }) {
    final vehicleModel = VehicleModel(
      id: vehicle.id,
      vehicleName: vehicle.vehicleName,
      registrationNumber: vehicle.registrationNumber,
      rcExpiryDate: vehicle.rcExpiryDate,
      insuranceExpiryDate: vehicle.insuranceExpiryDate,
      pucExpiryDate: vehicle.pucExpiryDate,
    );
    return remoteDataSource.addVehicle(
      vehicleModel,
      rcFile: rcFile,
      insuranceFile: insuranceFile,
      pucFile: pucFile,
    );
  }

  @override
  Future<void> deleteVehicle(Vehicle vehicle) {
    // Use the generic service to perform the deletion
    return deletionService.deleteItem(
      collectionName: 'vehicles',
      documentId: vehicle.id,
      // Pass all possible file URLs to ensure they are all deleted
      fileUrls: [
        vehicle.rcDocumentUrl,
        vehicle.insuranceDocumentUrl,
        vehicle.pucDocumentUrl,
      ],
    );
  }
}
