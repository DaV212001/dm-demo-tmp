import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/utils/constants.dart';
import 'package:e_commerce/utils/filled_data.dart';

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
      subcategoryId: int.parse(json["sub_category_id"]),
      image: json['image'] != null
          ? Constants.ImageAPI + json['image']
          : FilledData.imageCategory,
    );
  }
}
