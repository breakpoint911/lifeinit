import 'dart:io';

import '../../../shared/services/deletion_service.dart';
import '../../domain/data/models/property_model.dart';
import '../../domain/entities/property.dart';
import '../../domain/repositories/property_repository.dart';
import '../datasources/property_remote_datasource.dart';

class PropertyRepositoryImpl implements PropertyRepository {
  final PropertyRemoteDataSource remoteDataSource;
  final DeletionService deletionService; // Add the service as a dependency

  PropertyRepositoryImpl({
    required this.remoteDataSource,
    required this.deletionService, // Require it in the constructor
  });
  @override
  Stream<List<Property>> getProperties() => remoteDataSource.getProperties();

  @override
  Future<void> addProperty(
    Property property, {
    File? saleDeedFile,
    File? taxReceiptFile,
    File? insuranceFile,
  }) {
    final model = PropertyModel(
      id: property.id,
      propertyNickname: property.propertyNickname,
      propertyType: property.propertyType,
      address: property.address,
      electricityProvider: property.electricityProvider,
      electricityConsumerNumber: property.electricityConsumerNumber,
      waterProvider: property.waterProvider,
      waterConnectionId: property.waterConnectionId,
      gasProvider: property.gasProvider,
      gasConsumerId: property.gasConsumerId,
    );
    return remoteDataSource.addProperty(
      model,
      saleDeedFile: saleDeedFile,
      taxReceiptFile: taxReceiptFile,
      insuranceFile: insuranceFile,
    );
  }

  @override
  Future<void> deleteProperty(Property property) {
    // Use the generic service to perform the deletion
    return deletionService.deleteItem(
      collectionName: 'properties',
      documentId: property.id,
      // Pass all possible file URLs to ensure they are all deleted
      fileUrls: [
        property.saleDeedUrl,
        property.propertyTaxReceiptUrl,
        property.homeInsuranceUrl,
      ],
    );
  }
}
