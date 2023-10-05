import 'package:e_commerce/models/measurement.dart';

class ItemVariation {
  int id;
  List<Measurement> measurements;
  double price;
  double discountPrice;
  int quantity;
  List<String>? images;

  ItemVariation({
    required this.id,
    required this.measurements,
    required this.price,
    required this.quantity,
    this.images,
    required this.discountPrice
  });

  factory ItemVariation.fromJson(Map<String, dynamic> json) {
    return ItemVariation(
      id: json['id'],
      measurements: (json['measurements'] as List)
          .map((measurementJson) => Measurement.fromJson(measurementJson))
          .toList(),
      price: json['price'].toDouble(),
      discountPrice: json['discount_price'].toDouble(),
      quantity: json['quantity'],
      images: List<String>.from(json['images']),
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
