import 'package:e_commerce/models/measurement.dart';
import 'package:e_commerce/utils/constants.dart';
import 'package:e_commerce/utils/filled_data.dart';

class ItemVariation {
  int id;
  List<Measurement> measurements;
  num price;
  double discountPrice;
  int quantity;
  List<String> images;

  ItemVariation(
      {required this.id,
      required this.measurements,
      required this.price,
      required this.quantity,
      required this.images,
      required this.discountPrice});

  factory ItemVariation.fromJson(Map<String, dynamic> json) {
    List<String> images = json['images'] != null && json['images'].isNotEmpty
        ? List<String>.from(json['images'])
            .map((image) => Constants.ImageAPI + image)
            .toList()
        : [""];
    return ItemVariation(
      id: json['id'],
      images: images,
      measurements: (json['measurements'] as List)
          .map((measurementJson) => Measurement.fromJson(measurementJson))
          .toList(),
      price: json['price'] != null
          ? json['price'] is String
              ? double.parse(json['price'])
              : json['price']
          : 0.0,
      discountPrice: double.parse(
        json['discount_price'] != null
            ? json['discount_price'] is int || json['discount_price'] is double
                ? json['discount_price'].toString()
                : json['discount_price'] is String
                    ? json['discount_price']
                    : json['discount_price'].toString()
            : json['price'],
      ),
      quantity:
          json['in_stock'] != null ? json['in_stock'] : FilledData.quantity,
    );
  }
  factory ItemVariation.fromCategoryJson(Map<String, dynamic> json) {
    List<String> images = [""];
    Measurement measurement = Measurement(value: 2);
    List<Measurement> measurementList = [measurement];
    return ItemVariation(
        id: json['id'],
        images: images,
        price: double.parse(json['price']),
        measurements: measurementList,
        discountPrice: double.parse(json['discount_price'] ?? json['price']),
        quantity: FilledData.quantity);
  }
  @override
  String toString() {
    return 'ItemVariation{'
        'measurements: $measurements, '
        'price: $price, '
        'discount_price: $discountPrice, '
        'quantity: $quantity, '
        'images: $images}';
  }
}
