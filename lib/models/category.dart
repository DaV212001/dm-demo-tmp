import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/utils/constants.dart';
import 'package:e_commerce/utils/filled_data.dart';

class Category {
  int id;
  String name;
  String image;
  List<Subcategory> subcategories;
  DateTime? createdAt;
  DateTime? updatedAt;

  Category(
      {required this.id,
      required this.name,
      required this.subcategories,
      required this.image,
      this.createdAt,
      this.updatedAt});

  static List<Category> jsonToCategories(Map<String, dynamic> jsonData) {
    //Later move data up to service
    List<Category> categories = [];
    if (jsonData.containsKey('data')) {
      var categoryData = jsonData['data'];
      categories = List<Category>.from(
          categoryData.map((category) => Category.fromJson(category)));
    }
    return categories;
  }

  factory Category.fromJson(Map<String, dynamic> json) {
    // Later remove manual image
    return Category(
      id: json['id'],
      name: json['name'][Language.getLocaleCode()] ?? json['name']["en"],
      image: json['image'] != null
          ? Constants.ImageAPI + json['image']
          : FilledData.imageCategory,
      subcategories: (json['sub_category'] as List)
          .map((subcategory) => Subcategory.fromJson(subcategory))
          .toList(),
    );
  }
}
