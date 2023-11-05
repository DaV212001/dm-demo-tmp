import 'package:google_maps_flutter/google_maps_flutter.dart';

class Address {
  int? id;
  int? type;
  String? country;
  String? city;
  String? subCity;
  String? woreda;
  String? other;
  LatLng? latLng;
  String? name;
  String? description;

  static final int MAP_LOCATION = 1;
  static final int TEXT_ADDRESS = 2;

  Address({this.id,
    this.type,
    this.country,
    this.city,
    this.subCity,
    this.woreda,
    this.other,
    this.latLng,
    this.name,
    this.description
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'country': country,
      'city': city,
      'subCity': subCity,
      'woreda': woreda,
      'other': other
    };
  }
  factory Address.fromOrderJson(Map<String, dynamic> json) {
    print("fromOrderJson $json");
    return Address(
      id: json['id'],
      country: json['country'],
      city: json['city'],
      subCity: json['region'],
      woreda: json['specific_address']
    );
  }
  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      type: json['type'],
      id: json['id'],
      country: json['country'],
      city: json['city'],
      subCity: json['subCity'],
      woreda: json['woreda'],
      other: json['other'],
      latLng: lotLngFromJson(json['lotLng']),
      name: json['name'],
      description: json['description'],
    );
  }

  static LatLng lotLngFromJson(Map<String, dynamic> json){
    return LatLng(json["lat"].toDouble(), json["lng"].toDouble());
  }
}
