import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/utils/constants.dart';

import 'item.dart';

class Category {
  int id;
  String name;
  String image;
  List<Subcategory> subcategories;
  List<Item>? items;
  DateTime? createdAt;
  DateTime? updatedAt;

  Category(
      {required this.id,
      required this.name,
      required this.subcategories,
      required this.image,
        this.items,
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
      image: Constants.ImageAPI + json['image'].toString(),
      subcategories: (json['sub_category'] as List)
          .map((subcategory) => Subcategory.fromJson(subcategory))
          .toList(),
    );
  }
  factory Category.fromCategoryJson(Map<String, dynamic> json) {
    print("Category.fromCategoryJson $json");
    Subcategory subCategory = Subcategory(
      categoryId: 0,
      name: "",
      id: 0,
      image: ""
    );
    List<Subcategory> subCat = [subCategory];
    // Later remove manual image
    return Category(
      id: json['id'],
      name: json['name'][Language.getLocaleCode()] ?? json['name']["en"],
      image: Constants.ImageAPI + json['image'].toString(),
      items: (json['products'] as List)
          .map((subcategory) => Item.fullFromCategoryJson(subcategory))
          .toList(),
      subcategories: subCat
    );
  }
}
