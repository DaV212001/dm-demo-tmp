import 'package:e_commerce/models/language.dart';

class SubSubcategory {
  int id;
  String name;
  String image;

  SubSubcategory(
      {required this.id, required this.name, required this.image});

  factory SubSubcategory.fromJson(Map<String, dynamic> json) {
    return SubSubcategory(
      id: json['id'],
      name: json['name'][Language.getLocaleCode()],
      image: "https://picsum.photos/id/1/300/300",
    );
  }
}
