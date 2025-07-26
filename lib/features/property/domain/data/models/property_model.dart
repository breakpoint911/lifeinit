import '../../entities/property.dart';

class PropertyModel extends Property {
  PropertyModel({
    required String id,
    required String propertyNickname,
    required String propertyType,
    required String address,
    String? saleDeedUrl,
    String? propertyTaxReceiptUrl,
    String? homeInsuranceUrl,
    String? electricityProvider,
    String? electricityConsumerNumber,
    String? waterProvider,
    String? waterConnectionId,
    String? gasProvider,
    String? gasConsumerId,
  }) : super(
         id: id,
         propertyNickname: propertyNickname,
         propertyType: propertyType,
         address: address,
         saleDeedUrl: saleDeedUrl,
         propertyTaxReceiptUrl: propertyTaxReceiptUrl,
         homeInsuranceUrl: homeInsuranceUrl,
         electricityProvider: electricityProvider,
         electricityConsumerNumber: electricityConsumerNumber,
         waterProvider: waterProvider,
         waterConnectionId: waterConnectionId,
         gasProvider: gasProvider,
         gasConsumerId: gasConsumerId,
       );

  factory PropertyModel.fromMap(String id, Map<String, dynamic> map) {
    return PropertyModel(
      id: id,
      propertyNickname: map['propertyNickname'],
      propertyType: map['propertyType'],
      address: map['address'],
      saleDeedUrl: map['saleDeedUrl'],
      propertyTaxReceiptUrl: map['propertyTaxReceiptUrl'],
      homeInsuranceUrl: map['homeInsuranceUrl'],
      electricityProvider: map['electricityProvider'],
      electricityConsumerNumber: map['electricityConsumerNumber'],
      waterProvider: map['waterProvider'],
      waterConnectionId: map['waterConnectionId'],
      gasProvider: map['gasProvider'],
      gasConsumerId: map['gasConsumerId'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'propertyNickname': propertyNickname,
      'propertyType': propertyType,
      'address': address,
      'saleDeedUrl': saleDeedUrl,
      'propertyTaxReceiptUrl': propertyTaxReceiptUrl,
      'homeInsuranceUrl': homeInsuranceUrl,
      'electricityProvider': electricityProvider,
      'electricityConsumerNumber': electricityConsumerNumber,
      'waterProvider': waterProvider,
      'waterConnectionId': waterConnectionId,
      'gasProvider': gasProvider,
      'gasConsumerId': gasConsumerId,
    };
  }

  PropertyModel copyWith({
    String? saleDeedUrl,
    String? propertyTaxReceiptUrl,
    String? homeInsuranceUrl,
  }) {
    return PropertyModel(
      id: id,
      propertyNickname: propertyNickname,
      propertyType: propertyType,
      address: address,
      saleDeedUrl: saleDeedUrl ?? this.saleDeedUrl,
      propertyTaxReceiptUrl:
          propertyTaxReceiptUrl ?? this.propertyTaxReceiptUrl,
      homeInsuranceUrl: homeInsuranceUrl ?? this.homeInsuranceUrl,
      electricityProvider: electricityProvider,
      electricityConsumerNumber: electricityConsumerNumber,
      waterProvider: waterProvider,
      waterConnectionId: waterConnectionId,
      gasProvider: gasProvider,
      gasConsumerId: gasConsumerId,
    );
  }
}
