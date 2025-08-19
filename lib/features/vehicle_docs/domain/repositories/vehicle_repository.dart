import 'dart:io';
import '../entities/vehicle.dart';

abstract class VehicleRepository {
  Stream<List<Vehicle>> getVehicles();
  Future<void> addVehicle(
    Vehicle vehicle, {
    File? rcFile,
    File? insuranceFile,
    File? pucFile,
  });
  Future<void> deleteVehicle(Vehicle vehicle);
}
