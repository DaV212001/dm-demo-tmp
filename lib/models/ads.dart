import 'package:e_commerce/utils/filled_data.dart';

import '../utils/constants.dart';
import 'language.dart';
class Promotions {
  int id;
  String image;
  String title;
  String productId;
  bool? isDeleted;
  // Product product;

  Promotions({
    required this.id,
    required this.image,
    required this.title,
    required this.productId,
    required this.isDeleted,
    // required this.product,
  });
  factory Promotions.fromJson(Map<String, dynamic> json) {
    String image = "${Constants.ImageAPI}" +
        json['image'];
    return Promotions(
      id: json['id'] ?? 0,
      image: json['image'] != null? image : FilledData.logo,
      title: json['title'] ?? "Promotions",
      productId: json['product_id'] ?? "0",
      isDeleted: json['is_deleted'] ?? false,
      // product: Product.fromJson(json['product']),
    );
  }

  static List<Promotions> fromJsonList(List<dynamic> json) {
    return json.map((promotion) => Promotions.fromJson(promotion)).toList();
  }
}

class Product {
  int id;
  String? image;
  String? name;
  String? description;
  String subSubCategoryId;
  bool isEssential;
  bool? isDeleted;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.subSubCategoryId,
    required this.isEssential,
    required this.isDeleted,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      image: json['image'],
      subSubCategoryId: json['sub_sub_category_id'],
      name: json["name"][Language.getLocaleCode()] ?? json['name']["en"],
      description: json["description"][Language.getLocaleCode()] ?? json['description']["en"],
      isEssential: json['is_essential'] == '1',
      isDeleted: json['is_deleted'],
    );
  }
}
