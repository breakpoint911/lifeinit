import 'dart:io';

import '../entities/land.dart';

abstract class LandRepository {
  Stream<List<Land>> getLands();
  Future<void> addLand(
    Land land, {
    File? saleDeedFile,
    File? taxReceiptFile,
    File? surveySketchFile,
    File? ecFile,
  });
  Future<void> deleteLand(Land land);
}
