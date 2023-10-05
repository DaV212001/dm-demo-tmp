import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/models/sub_subcategory.dart';

class Subcategory {
  int id;
  String name;
  String image;
  List<SubSubcategory> subSubcategories;
  int categoryId;
  DateTime? createdAt;
  DateTime? updatedAt;

  Subcategory({required this.id,
    required this.name,
    required this.image,
    required this.subSubcategories,
    required this.categoryId,
    this.createdAt, this.updatedAt
  });

  factory Subcategory.fromJson(Map<String, dynamic> json) {
    return Subcategory(
      id: json['id'],
      name: json['name'][Language.getLocaleCode()],
      image: json["image"],
      categoryId: json["category_id"],
      subSubcategories: (json['sub_sub_categories'] as List)
          .map((subSubcategory) =>
          SubSubcategory.fromJson(subSubcategory))
          .toList(),
    );
  }
}
