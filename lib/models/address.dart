import 'package:e_commerce/utils/filled_data.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Address {
  int? id;
  int? type;
  String? country;
  String? region;
  String? city;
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
    this.region,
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
      'subCity': region,
      'other': other
    };
  }
  factory Address.fromOrderJson(Map<String, dynamic> json) {
    print("fromOrderJson $json");
    return Address(
      id: json['id'],
      country: json['country'],
      city: json['city'],
      region: json['region'],
      other: json['specific_address']
    );
  }
  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      type: json['type'] ?? FilledData.addressType,
      id: json['id'],
      country: json['country'],
      city: json['city'],
      region: json['subCity'],
      other: json['other'],
      latLng: lotLngFromJson(json['lotLng']),
      name: json['name'],
      description: json['description'],
    );
  }

  static LatLng lotLngFromJson(Map<String, dynamic> json){
    return LatLng(json["lat"].toDouble(), json["lng"].toDouble());
  }

  static Map<String, dynamic> toAPIJson(Address address) {
    return {
      "country": address.country,
      "region": address.region,
      "city": address.city,
      "specific_address": address.other,
      "longitude": address.latLng?.longitude,
      "latitude": address.latLng?.latitude,
    };
  }
}
