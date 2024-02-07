import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/utils/constants.dart';
import 'package:e_commerce/models/item.dart';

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
    // Later remove manual image
    return Subcategory(
      id: json['id'],
      name: json['name'][Language.getLocaleCode()] ?? json['name']["en"],
      image: Constants.ImageAPI + json['image'].toString(),
      categoryId: int.parse(json["category_id"])
    );
  }

  factory Subcategory.fromSubcategoryJson(Map<String, dynamic> json) {
    return Subcategory(
        id: json['id'],
        name: json['name'][Language.getLocaleCode()] ?? json['name']["en"],
        image: Constants.ImageAPI + json['image'].toString(),
        items: (json['products'] as List)
            .map((subcategory) => Item.fullFromCategoryJson(subcategory))
            .toList(),
        categoryId: json['category_id']
    );
  }


}
