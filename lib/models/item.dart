import 'package:e_commerce/models/item_type.dart';
import 'package:e_commerce/models/item_variation.dart';

class Item {
  int id;
  String name;
  String thumbnailUrl;
  double? price;
  double? rating;
  double? discountPrice;
  String? description;
  int? noOfRating;
  List<String>? imagesUrl;
  ItemType? itemType;
  List<ItemVariation>? itemVariations;
  int quantity=0;

  Item(
      {
      required this.id,
      required this.name,
        required this.thumbnailUrl,
      this.price,
      this.rating,
      this.discountPrice,
      this.description,
      this.noOfRating,
      this.imagesUrl,
      this.itemType,
      this.itemVariations,
      this.quantity = 0});
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'price': price,
      'thumbnailUrl':thumbnailUrl
    };
  }
  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'],
      name: json['name'],
      quantity: json['quantity'],
      price: json['price'],
        thumbnailUrl: json['thumbnailUrl']
    );
  }
}
