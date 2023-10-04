import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/models/subcategory.dart';

class Category {
  int id;
  String name;
  String image;
  List<Subcategory> subcategories;

  Category(
      {required this.id,
      required this.name,
      required this.subcategories,
      required this.image});

  static List<Category> convertJsonToCategories(Map<String, dynamic> jsonData) {
    List<Category> categories = [];
    if (jsonData.containsKey('data') && jsonData['data'].containsKey('data')) {
      var categoryData = jsonData['data']['data'];
      categories = List<Category>.from(
          categoryData.map((category) => Category.fromJson(category)));
    }
    return categories;
  }

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'][Language.getLocaleCode()],
      image: json['image'],
      subcategories: (json['sub_categories'] as List)
          .map((subcategory) => Subcategory.fromJson(subcategory))
          .toList(),
    );
  }
}
