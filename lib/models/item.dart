import 'package:e_commerce/models/extra.dart';
import 'package:e_commerce/models/item_type.dart';
import 'package:e_commerce/models/item_variation.dart';
import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/models/review.dart';
import 'package:flutter/material.dart';

class Item {
  int id;
  String name;
  String thumbnailUrl;
  int quantity;
  double price; //Later to be removed
  double rating;
  double? discountPrice;
  String? description;
  int? noOfRating;
  List<String>? imagesUrl; //Later to be removed
  ItemType? itemType;
  List<ItemVariation>? itemVariations;
  List<Extra>? extras;
  List<Review>? reviews;
  List<Item>? similarProducts;

  Item({
    required this.id,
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
    double rating = json["rating"] != null ? json["rating"].toDouble() : 2;//Todo remove
    return Item(
        id: json["id"],
        name: json["name"][Language.getLocaleCode()] ?? json['name']["en"],
        price: json["price"].toDouble(),
        discountPrice: json["discount_price"].toDouble() ?? null,
        description: json["description"][Language.getLocaleCode()] ??
            json['description']["en"],
        rating: rating,
        quantity: json["quantity"] ?? 0,
        thumbnailUrl: json["image"] ??
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png");
  }

  factory Item.fromJsonSimilar(Map<String, dynamic> json) {
    return Item(
        id: json['id'],
        name: json['name'][Language.getLocaleCode()] ?? json['name']["en"],
        quantity: json['quantity'] ?? 0,
        price: json['price'] ?? 0,
        thumbnailUrl: json['image'] ??
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
        rating: json['rating'].toDouble());
  }

  factory Item.fullFromJson(Map<String, dynamic> json) {
    var itemData = json['data'];
    final firstItemVariationJson =
        ItemVariation.fromJson(itemData['item_variation'][0]);
    List<Extra> extras = [
      Extra(
        icon: Icons.insert_drive_file_outlined,
        title: "Specifications",
        description: "Brand, Express Delivery, Model",
        body: """
                - Size : 
                - Brand : 
                - Colors:""",
      ),
      Extra(
        icon: Icons.local_shipping_outlined,
        title: "Delivery Option",
        description: "Paid Delivery for BR25",
        body: "",
      ),
      Extra(
        icon: Icons.shield_outlined,
        title: "Services",
        description: "Warranty Available and 7-day returns",
        body: "",
      ),
      Extra(
        icon: Icons.payment,
        title: "Payment Option",
        description: "Credit Card, Mobile Money, Loans, Cash",
        body: "",
      ),
    ];

    return Item(
      id: itemData['id'],
      name:
          itemData['name'][Language.getLocaleCode()] ?? itemData['name']["en"],
      quantity: itemData['quantity'] ?? 0,
      thumbnailUrl: itemData['thumbnailUrl'],
      rating: itemData['rating'].toDouble(),
      description: itemData['description'][Language.getLocaleCode()] ??
          itemData['description']["en"],
      noOfRating: itemData['noOfRating'],
      price: firstItemVariationJson.price,
      discountPrice: firstItemVariationJson.discountPrice,
      imagesUrl: firstItemVariationJson.images,
      itemType: ItemType.fromJson(itemData['item_type']),
      itemVariations: (itemData['item_variation'] as List)
          .map((variation) => ItemVariation.fromJson(variation))
          .toList(),
      extras:
      // itemData['extras'] != null
      //     ? (itemData['extras'] as List)
      //         .map((extra) => Extra.fromJson(extra))
      //         .toList()
      //     :
      extras,
      reviews: (itemData['customer_reviews'] as List)
          .map((review) => Review.fromJson(review))
          .toList(),
      similarProducts: (itemData['similar_products'] as List)
          .map((product) => Item.fromJsonSimilar(product))
          .toList(),
    );
  }

  @override
  String toString() {
    return 'Item{id: $id, name: $name, thumbnailUrl: $thumbnailUrl, quantity: $quantity, price: $price, '
        'rating: $rating, discountPrice: $discountPrice, description: $description, noOfRating: $noOfRating, '
        'imagesUrl: $imagesUrl, itemType: $itemType, itemVariations: $itemVariations, extras: $extras, '
        'reviews: $reviews, similarProducts: $similarProducts}';
  }
}
