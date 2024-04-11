import 'package:google_maps_flutter/google_maps_flutter.dart';

class Address {
  int? id;
  int? type;
  String? country;
  String? region;
  String? city;
  String? specificAddress;
  LatLng? latLng;

  static final int MAP_LOCATION = 1;
  static final int TEXT_ADDRESS = 2;

  Address({
    this.id,
    this.type,
    this.country,
    this.city,
    this.region,
    this.specificAddress,
    this.latLng,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'country': country,
      'city': city,
      'subCity': region,
      'other': specificAddress
    };
  }

  factory Address.fromOrderJson(Map<String, dynamic> json) {
    print("fromOrderJson $json");
    return Address(
        id: json['id'],
        country: json['country'],
        city: json['city'],
        region: json['region'],
        specificAddress: json['specific_address']);
  }

  factory Address.fromJson(Map<String, dynamic> json) {
    print(json);
    int type = json['city'] != null ? TEXT_ADDRESS : MAP_LOCATION;
    double? longitude = double.parse(json["longitude"] ?? "1");
    double? latitude = double.parse(json["latitude"] ?? "1");
    print(type);
    return Address(
        type: type,
        id: json['id'],
        country: json['country'],
        city: json['city'],
        region: json['region'],
        specificAddress: json['specific_address'],
        latLng: json["longitude"] != null ? LatLng(longitude, latitude) : null);
  }

  static Map<String, dynamic> toAPIJson(Address address) {
    return {
      "country": address.country ?? "",
      "region": address.region ?? "",
      "city": address.city ?? "",
      "specific_address": address.specificAddress ?? "",
      "longitude": address.latLng?.longitude != null
          ? address.latLng?.longitude.toString()
          : "",
      "latitude": address.latLng?.latitude != null
          ? address.latLng?.latitude.toString()
          : ""
    };
  }

  @override
  String toString() {
    List<String> fields = [];
    if (id != null) fields.add('\nid: $id');
    if (type != null) fields.add('\ntype: $type');
    if (country != null) fields.add('\ncountry: $country');
    if (region != null) fields.add('\nregion: $region');
    if (city != null) fields.add('\ncity: $city');
    if (specificAddress != null)
      fields.add('\nspecificAddress: $specificAddress');
    if (latLng != null) fields.add('\nlongitude: ${latLng?.longitude}');
    if (latLng != null) fields.add('\nlatitude: ${latLng?.latitude}');
    return '${fields.join(', ')}';
  }
}
