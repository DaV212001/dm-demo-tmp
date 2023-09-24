import 'package:e_commerce/models/extra.dart';
import 'package:e_commerce/models/item_type.dart';
import 'package:e_commerce/models/item_variation.dart';
import 'package:e_commerce/models/review.dart';

class Item {
  int id;
  String name;
  String thumbnailUrl;
  int quantity;
  double price;//Later to be removed
  double rating;
  double? discountPrice;
  String? description;
  int? noOfRating;
  List<String>? imagesUrl; //Later to be removed
  ItemType? itemType;
  List<ItemVariation>? itemVariations;
  List<Extra>? extras;
  List<Review>? reviews;
  List<Item>? similarProducts;//Later change to int to avoid circular reference

  Item(
      {required this.id,
      required this.name,
      required this.thumbnailUrl,
      required this.price,
      required this.rating,
      this.discountPrice,
      this.description,
      this.noOfRating,
      this.imagesUrl,
      this.itemType,
      this.itemVariations,
      this.quantity = 0,
      this.extras,
      this.reviews,
      this.similarProducts,
      });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'price': price,
      'thumbnailUrl': thumbnailUrl,
      'rating': rating
    };
  }

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
        id: json['id'],
        name: json['name'],
        quantity: json['quantity'],
        price: json['price'],
        thumbnailUrl: json['thumbnailUrl'],
        rating: json['rating']
    );
  }
}
