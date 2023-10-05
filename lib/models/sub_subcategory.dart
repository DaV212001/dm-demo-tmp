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
    // Later remove manual image
    return SubSubcategory(
      id: json['id'],
      name: json['name'][Language.getLocaleCode()] ?? json['name']["en"],
      subcategoryId: json["sub_category_id"],
      image: json['image'] ?? "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
    );
  }
}
