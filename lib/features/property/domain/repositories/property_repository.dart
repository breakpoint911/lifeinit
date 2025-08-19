import 'dart:io';

import '../entities/property.dart';

abstract class PropertyRepository {
  Stream<List<Property>> getProperties();
  Future<void> addProperty(
    Property property, {
    File? saleDeedFile,
    File? taxReceiptFile,
    File? insuranceFile,
  });
  Future<void> deleteProperty(Property property);
}
