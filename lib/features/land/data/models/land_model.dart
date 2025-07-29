import '../../domain/entities/land.dart';

class LandModel extends Land {
  LandModel({
    required String id,
    required String landNickname,
    required String surveyNumber,
    required String location,
    required double totalArea,
    required String areaUnit,
    required String zoningType,
    String? saleDeedUrl,
    String? landTaxReceiptUrl,
    String? surveySketchUrl,
    String? ecUrl,
  }) : super(
         id: id,
         landNickname: landNickname,
         surveyNumber: surveyNumber,
         location: location,
         totalArea: totalArea,
         areaUnit: areaUnit,
         zoningType: zoningType,
         saleDeedUrl: saleDeedUrl,
         landTaxReceiptUrl: landTaxReceiptUrl,
         surveySketchUrl: surveySketchUrl,
         ecUrl: ecUrl,
       );

  factory LandModel.fromMap(String id, Map<String, dynamic> map) {
    return LandModel(
      id: id,
      landNickname: map['landNickname'],
      surveyNumber: map['surveyNumber'],
      location: map['location'],
      totalArea: (map['totalArea'] as num).toDouble(),
      areaUnit: map['areaUnit'],
      zoningType: map['zoningType'],
      saleDeedUrl: map['saleDeedUrl'],
      landTaxReceiptUrl: map['landTaxReceiptUrl'],
      surveySketchUrl: map['surveySketchUrl'],
      ecUrl: map['ecUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'landNickname': landNickname,
      'surveyNumber': surveyNumber,
      'location': location,
      'totalArea': totalArea,
      'areaUnit': areaUnit,
      'zoningType': zoningType,
      'saleDeedUrl': saleDeedUrl,
      'landTaxReceiptUrl': landTaxReceiptUrl,
      'surveySketchUrl': surveySketchUrl,
      'ecUrl': ecUrl,
    };
  }

  LandModel copyWith({
    String? saleDeedUrl,
    String? landTaxReceiptUrl,
    String? surveySketchUrl,
    String? ecUrl,
  }) {
    return LandModel(
      id: id,
      landNickname: landNickname,
      surveyNumber: surveyNumber,
      location: location,
      totalArea: totalArea,
      areaUnit: areaUnit,
      zoningType: zoningType,
      saleDeedUrl: saleDeedUrl ?? this.saleDeedUrl,
      landTaxReceiptUrl: landTaxReceiptUrl ?? this.landTaxReceiptUrl,
      surveySketchUrl: surveySketchUrl ?? this.surveySketchUrl,
      ecUrl: ecUrl ?? this.ecUrl,
    );
  }
}
