import 'dart:io';
import '../data/datasources/vehicle_remote_datasource.dart';
import '../data/models/vehicle_model.dart';
import '../domain/entities/vehicle.dart';
import '../domain/repositories/vehicle_repository.dart';

class VehicleRepositoryImpl implements VehicleRepository {
  final VehicleRemoteDataSource remoteDataSource;

  VehicleRepositoryImpl(this.remoteDataSource);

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
}
