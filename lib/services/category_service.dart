import 'package:e_commerce/models/category.dart';

class CategoryService {
  Future<List<Category>> fetchCategories() async{
    List<dynamic> jsonData = [
      {
        "name": "Electronics",
        "image": "assets/images/laptop.png",
        "subcategories": ["laptops", "smartphones"]
      },
      {
        "name": "Fashion",
        "image": "assets/images/laptop.png",
        "subcategories": [
          "fragrances",
          "tops",
          "womens-dresses",
          "womens-shoes",
          "mens-shirts",
          "mens-shoes",
          "mens-watches",
          "womens-watches",
          "womens-bags",
          "womens-jewellery",
          "sunglasses"
        ]
      },
      {
        "name": "Baby Kids and Toys (Others)",
        "image": "assets/images/laptop.png",
        "subcategories": [
          "fragrances",
          "skincare",
          "groceries",
          "home-decoration",
          "furniture",
          "sunglasses",
          "automotive",
          "motorcycle",
          "lighting"
        ]
      }
    ];
    await Future.delayed(const Duration(seconds: 1)); // just to simulate fetching time

    final List<Category> listOfCategories = jsonData.map((category) {
      return Category(
        name: category["name"],
        subcategories: category["subcategories"],
        image: category["image"]
      );
    }).toList();
    return listOfCategories;
  }
}
