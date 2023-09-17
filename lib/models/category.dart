import 'package:e_commerce/models/subcategory.dart';

class Category{
  String name;
  String image;
  List<Subcategory> subcategories;

  Category({required this.name, required this.subcategories, required this.image});
}