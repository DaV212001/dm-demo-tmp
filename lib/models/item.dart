import 'package:e_commerce/models/extra.dart';
import 'package:e_commerce/models/item_type.dart';
import 'package:e_commerce/models/item_variation.dart';
import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/utils/constants.dart';
import 'package:e_commerce/utils/filled_data.dart';
import 'package:e_commerce/utils/error_util.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/category.dart';
class Item {
  int id;
  String name;
  String thumbnailUrl;
  int quantity;
  double price;
  double rating;
  int minimumOrder;
  double discountPrice;
  String? description;
  int? noOfRating;
  List<String>? imagesUrl;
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
    required this.minimumOrder,
    required this.discountPrice,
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
    print("==================================================");
    print(json['rating']);
    print("==================================================");
    double rating = json["rating"] != null
        ? double.parse(json["rating"].toString())
        : FilledData.rating;

    double price =
    json["price"] != null ? double.parse(json["price"]) : FilledData.price2;
    double discountPrice = json["discount_price"] != null
        ? double.parse(json["discount_price"])
        : price;
    return Item(
        id: json["id"],
        name: json["name"][Language.getLocaleCode()] ?? json['name']["en"],
        price: price,
        discountPrice: discountPrice,
        description: json["description"][Language.getLocaleCode()] ??
            json['description']["en"] ??
            FilledData.description,
        rating: rating,
        quantity: json["quantity"] != null
            ? int.parse(json["quantity"])
            : FilledData.quantity,
        thumbnailUrl: Constants.ImageAPI + json['image'].toString(),
        minimumOrder: json["min_order"] ?? FilledData.minOrder);
  }

  factory Item.fromJsonSimilar(Map<String, dynamic> json) {
    double price = json["price"] != null
        ? double.parse(json["price"])
        : FilledData.price2;
    return Item(
        id: json['id'],
        name: json['name'][Language.getLocaleCode()] ?? json['name']["en"],
        quantity: json['quantity'] ?? FilledData.quantity,
        price: price,
        discountPrice: json["discount_price"] != null
            ? double.parse(json["discount_price"])
            : price,
        thumbnailUrl: Constants.ImageAPI + json['image'].toString(),
        rating: json['rating'] != null
            ? json['rating'].toDouble()
            : FilledData.rating,
        minimumOrder: json["min_order"] ?? FilledData.minOrder);
  }
  static Future<Item> fromCategory(Map<String, dynamic> data) async {
        print("Future<Item> fromCategory = $data");
        print("Future<Item> fromCategory = ${data['id']}");

        await ErrorUtil.checkConnection();

        final response = await http.get(Uri.parse(
            '${Constants.API}/product/${data['id']}?populate=true'));

        Map<String, dynamic> jsonData = json.decode(response.body);
        print(jsonData['data']);
        Map<String, dynamic> itemData = jsonData['data'];
        print("itemData $itemData");
        print(itemData['item_variation'].toString() != "[]");
        print(itemData['rating'].toString() != "[]");
        final firstItemVariationJson = itemData['item_variation'].toString() != "[]" ?
        ItemVariation.fromJson(itemData['item_variation'][0]) :
        ItemVariation(id: -1,
            measurements: [],
            price: 0,
            quantity: 0,
            images: [],
            discountPrice: 0);
        final List<dynamic> reviews = itemData['customer_reviews']["data"] as List;
        return Item(
          id: itemData['id'],
          name:
          itemData['name'][Language.getLocaleCode()] ?? itemData['name']["en"],
          quantity: itemData["quantity"] != null
              ? int.parse(itemData["quantity"])
              : FilledData.quantity,
          thumbnailUrl: Constants.ImageAPI + itemData['thumbnailUrl'].toString(),
          minimumOrder: itemData["min_order"] ?? FilledData.minOrder,
          rating: itemData['rating'].toDouble(),
          description: itemData['description'][Language.getLocaleCode()] ??
              itemData['description']["en"] ??
              FilledData.description,
          noOfRating: itemData['noOfRating'] ?? FilledData.noOfReview,
          price: firstItemVariationJson.price,
          discountPrice: firstItemVariationJson.discountPrice,
          imagesUrl: firstItemVariationJson.images.isNotEmpty
              ? firstItemVariationJson.images
              : [""],
          itemType: ItemType.fromJson(itemData['item_type']),
          itemVariations: (itemData['item_variation'] as List)
              .map((variation) => ItemVariation.fromJson(variation))
              .toList(),
          extras: (itemData['product_notes'] as List)
              .map((extra) => Extra.fromJson(extra))
              .toList(),
          reviews: reviews.isNotEmpty
              ? (reviews).map((review) => Review.fromJson(review)).toList()
              : FilledData.reviews,
          similarProducts: (itemData['similar_products'] as List)
              .map((product) => Item.fromJsonSimilar(product))
              .toList(),
        );
  }
  factory Item.fullFromJson(Map<String, dynamic> json) {
    var itemData = json['data'];
    print("====================================================");
    print(itemData['item_variation'].toString() != "[]");
    print(itemData['rating'].toString() != "[]");
    final firstItemVariationJson = itemData['item_variation'].toString() != "[]" ?
    ItemVariation.fromJson(itemData['item_variation'][0]) :
    ItemVariation(id: -1,
        measurements: [],
        price: 0,
        quantity: 0,
        images: [],
        discountPrice: 0);
    final List<dynamic> reviews = itemData['customer_reviews']["data"] as List;
    return Item(
      id: itemData['id'],
      name:
      itemData['name'][Language.getLocaleCode()] ?? itemData['name']["en"],
      quantity: json["quantity"] != null
          ? int.parse(json["quantity"])
          : FilledData.quantity,
      thumbnailUrl: Constants.ImageAPI + itemData['thumbnailUrl'].toString(),
      minimumOrder: json["min_order"] ?? FilledData.minOrder,
      rating: itemData['rating'].toDouble(),
      description: itemData['description'][Language.getLocaleCode()] ??
          itemData['description']["en"] ??
          FilledData.description,
      noOfRating: itemData['noOfRating'] ?? FilledData.noOfReview,
      price: firstItemVariationJson.price,
      discountPrice: firstItemVariationJson.discountPrice,
      imagesUrl: firstItemVariationJson.images.isNotEmpty
          ? firstItemVariationJson.images
          : [""],
      itemType: ItemType.fromJson(itemData['item_type']),
      itemVariations: (itemData['item_variation'] as List)
          .map((variation) => ItemVariation.fromJson(variation))
          .toList(),
      extras: (itemData['product_notes'] as List)
          .map((extra) => Extra.fromJson(extra))
          .toList(),
      reviews: reviews.isNotEmpty
          ? (reviews).map((review) => Review.fromJson(review)).toList()
          : FilledData.reviews,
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
