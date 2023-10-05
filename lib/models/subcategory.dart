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
    // Later remove manual image
    return Subcategory(
      id: json['id'],
      name: json['name'][Language.getLocaleCode()] ?? json['name']["en"],
      image: json['image'] ?? "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
      categoryId: json["category_id"],
      subSubcategories: (json['sub_sub_category'] as List)
          .map((subSubcategory) =>
          SubSubcategory.fromJson(subSubcategory))
          .toList(),
    );
  }
}
