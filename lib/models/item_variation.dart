import 'package:e_commerce/models/measurement.dart';
import 'package:e_commerce/utils/filled_data.dart';

class ItemVariation {
  int id;
  List<Measurement> measurements;
  double price;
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
    return ItemVariation(
      id: json['id'],
      images: json['images'] != []
          ? List<String>.from(json['images'])
          : FilledData.images,
      measurements: (json['measurements'] as List)
          .map((measurementJson) => Measurement.fromJson(measurementJson))
          .toList(),
      price: double.parse(json['price']),
      discountPrice: double.parse(json['discount_price'] ?? json['price']),
      quantity: json['quantity'] != null
          ? int.parse(json['quantity'])
          : FilledData.quantity,
    );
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
