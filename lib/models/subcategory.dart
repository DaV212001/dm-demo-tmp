import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/utils/constants.dart';

class Subcategory {
  int id;
  String name;
  String image;
  int categoryId;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<Item>? items;

  Subcategory(
      {required this.id,
      required this.name,
      required this.image,
      required this.categoryId,
      this.items,
      this.createdAt,
      this.updatedAt});

  factory Subcategory.fromJson(Map<String, dynamic> json) {
    return Subcategory(
      id: json['id'],
      name: json['name'][Language.getLocaleCode()] ?? json['name']["en"],
      image: Constants.ImageAPI + json['image'].toString(),
      categoryId: json["category_id"] is String
          ? int.parse(json["category_id"])
          : json["category_id"],
    );
  }
}
