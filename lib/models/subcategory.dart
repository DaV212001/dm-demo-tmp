import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/models/sub_subcategory.dart';

class Subcategory {
  int id;
  String name;
  String image;
  List<SubSubcategory> subSubcategories;

  Subcategory(
      {required this.id,
      required this.name,
      required this.image,
      required this.subSubcategories});

  factory Subcategory.fromJson(Map<String, dynamic> json) {
    return Subcategory(
      id: json['id'],
      name: json['name'][Language.getLocaleCode()],
      image: "https://picsum.photos/id/0/300/200",
      subSubcategories: (json['sub_sub_categories'] as List)
          .map((subSubcategory) =>
          SubSubcategory.fromJson(subSubcategory))
          .toList(),
    );
  }
}
