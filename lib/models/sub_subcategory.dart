import 'package:e_commerce/models/language.dart';

class SubSubcategory {
  int id;
  String name;
  String image;
  int subcategoryId;
  DateTime? createdAt;
  DateTime? updatedAt;

  SubSubcategory(
      {required this.id,
      required this.name,
      required this.image,
      required this.subcategoryId,
      this.createdAt,
      this.updatedAt});

  factory SubSubcategory.fromJson(Map<String, dynamic> json) {
    return SubSubcategory(
      id: json['id'],
      name: json['name'][Language.getLocaleCode()],
      subcategoryId: json["sub_category_id"],
      image: json["image"],
    );
  }
}
