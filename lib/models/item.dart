import 'package:e_commerce/models/delivery.dart';
import 'package:e_commerce/models/extra.dart';
import 'package:e_commerce/models/item_type.dart';
import 'package:e_commerce/models/item_variation.dart';
import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/utils/constants.dart';
import 'package:e_commerce/utils/filled_data.dart';

class Item {
  int id;
  String name;
  String thumbnailUrl;
  int quantity;
  num price;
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
  double? weight;
  List<Delivery>? delivery;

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
    this.weight,
    this.delivery,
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
    double rating = json["rating"] != null
        ? double.parse(json["rating"].toString())
        : FilledData.rating;

    num price = json["price"] != null
        ? json["price"] is String
            ? double.parse(json["price"].toString())
            : json["price"]
        : FilledData.price2;
    num discountPrice = json["discount_price"] != null
        ? json["discount_price"] is String
            ? num.parse(json["discount_price"])
            : json["discount_price"]
        : price.toDouble();
    return Item(
        id: json["id"],
        name: json["name"][Language.getLocaleCode()] ?? json['name']["en"],
        price: price.toDouble(),
        discountPrice: discountPrice.toDouble(),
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

  factory Item.fromPopularJson(Map<String, dynamic> json) {
    // double rating = json["rating"] != null
    //     ? double.parse(json["rating"].toString())
    //     : FilledData.rating;
    dynamic product = json['product'];
    num price = json["price"] != null
        ? json["price"] is String
            ? num.parse(json["price"])
            : json["price"]
        : FilledData.price2;
    num discountPrice = json["discount_price"] != null
        ? json["discount_price"] is String
            ? num.parse(json["discount_price"])
            : json["discount_price"]
        : price;
    return Item(
        id: product["id"],
        name:
            product["name"][Language.getLocaleCode()] ?? product['name']["en"],
        price: price.toDouble(),
        discountPrice: discountPrice.toDouble(),
        description: product["description"][Language.getLocaleCode()] ??
            product['description']["en"] ??
            FilledData.description,
        rating: FilledData.rating,
        quantity: json["quantity"] != null
            ? int.parse(json["quantity"])
            : FilledData.quantity,
        thumbnailUrl: Constants.ImageAPI + product['image'].toString(),
        minimumOrder: json["min_order"] ?? FilledData.minOrder);
  }
  factory Item.fromJsonSimilar(Map<String, dynamic> json) {
    double price = json["price"] != null
        ? json['price'] is int
            ? double.parse(json['price'].toString())
            : json['price'] is String
                ? double.parse(json['price'])
                : json['price']
        : FilledData.price2;
    return Item(
        id: json['id'],
        name: json['name'][Language.getLocaleCode()] ?? json['name']["en"],
        quantity: json['quantity'] != null
            ? int.parse(json['quantity'].toString())
            : FilledData.quantity,
        price: price,
        discountPrice: json["discount_price"] != null
            ? double.parse(json["discount_price"].toString())
            : price,
        thumbnailUrl: Constants.ImageAPI + json['image'].toString(),
        rating: json['rating'] != null
            ? json['rating'].toDouble()
            : FilledData.rating,
        minimumOrder: json["min_order"] ?? FilledData.minOrder);
  }

  factory Item.fullFromJson(Map<String, dynamic> json) {
    var itemData = json['data'];
    final firstItemVariationJson = itemData['item_variation'].toString() != "[]"
        ? ItemVariation.fromJson(itemData['item_variation'][0])
        : ItemVariation(
            id: -1,
            measurements: [],
            price: 0,
            quantity: 0,
            images: [],
            discountPrice: 0);
    final List<dynamic> reviews = itemData['customer_reviews']["data"] as List;
    return Item(
        id: itemData['id'],
        name: itemData['name'][Language.getLocaleCode()] ??
            itemData['name']["en"],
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
            : [],
        similarProducts: (itemData['similar_products'] as List)
            .map((product) => Item.fromJsonSimilar(product))
            .toList(),
        delivery: (itemData['delivery'] as List)
            .map((delivery) => Delivery.fromJson(delivery))
            .toList(),
        weight: json['weight'] ?? 1);
  }

  factory Item.fullFromCategoryJson(Map<String, dynamic> itemData) {
    final firstItemVariationJson = itemData['item_varations'].toString() != "[]"
        ? ItemVariation.fromCategoryJson(itemData['item_varations'][0])
        : ItemVariation(
            id: -1,
            measurements: [],
            price: 0,
            quantity: 0,
            images: [],
            discountPrice: 0);
    return Item(
        id: itemData['id'],
        name: itemData['name'][Language.getLocaleCode()] ??
            itemData['name']["en"],
        thumbnailUrl: Constants.ImageAPI + itemData['image'].toString(),
        minimumOrder: itemData["min_order"] ?? FilledData.minOrder,
        rating: itemData['rating'] ?? FilledData.rating,
        description: itemData['description'][Language.getLocaleCode()] ??
            itemData['description']["en"] ??
            FilledData.description,
        noOfRating: itemData['noOfRating'] ?? FilledData.noOfReview,
        price: firstItemVariationJson.price,
        discountPrice: firstItemVariationJson.discountPrice,
        imagesUrl: firstItemVariationJson.images.isNotEmpty
            ? firstItemVariationJson.images
            : [""]);
  }

  factory Item.fullFromSubCategoryJson(Map<String, dynamic> itemData) {
    double price = itemData["price"] != null
        ? double.parse(itemData["price"])
        : FilledData.price2;
    double discountPrice = itemData["discount_price"] != null
        ? double.parse(itemData["discount_price"])
        : price;
    return Item(
      id: itemData['id'],
      name:
          itemData['name'][Language.getLocaleCode()] ?? itemData['name']["en"],
      thumbnailUrl: Constants.ImageAPI + itemData['image'].toString(),
      minimumOrder: itemData["min_order"] ?? FilledData.minOrder,
      rating: itemData['rating'] ?? FilledData.rating,
      description: itemData['description'][Language.getLocaleCode()] ??
          itemData['description']["en"] ??
          FilledData.description,
      price: price,
      discountPrice: discountPrice,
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
