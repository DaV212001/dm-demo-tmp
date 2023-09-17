import 'package:e_commerce/models/category.dart';

import '../models/subcategory.dart';

class CategoryService {
  Future<List<Category>> fetchCategories() async {
    List<dynamic> jsonData = [
      {
        "name": "Electronics",
        "image": "assets/images/laptop.png",
        "subcategories": [
          {"name": "laptops", "image": ""},
          {"name": "smartphones", "image": ""}
        ]
      },
      {
        "name": "Fashion",
        "image": "assets/images/laptop.png",
        "subcategories": [
          {"name": "fragrances", "image": ""},
          {"name": "tops", "image": ""},
          {"name": "fragrances", "image": ""},
          {"name": "womens-dresses", "image": ""},
          {"name": "womens-shoes", "image": ""},
          {"name": "mens-shirts", "image": ""},
          {"name": "mens-shoes", "image": ""},
          {"name": "mens-watches", "image": ""},
          {"name": "womens-watches", "image": ""},
          {"name": "womens-bags", "image": ""},
          {"name": "womens-jewellery", "image": ""},
          {"name": "sunglasses", "image": ""},
        ]
      },
      {
        "name": "Baby Kids and Toys (Others)",
        "image": "assets/images/laptop.png",
        "subcategories": [
          {"name": "groceries", "image": ""},
          {"name": "home-decoration", "image": ""},
          {"name": "furniture", "image": ""},
          {"name": "sunglasses", "image": ""},
          {"name": "automotive", "image": ""},
          {"name": "motorcycle", "image": ""},
          {"name": "lighting", "image": ""},
        ]
      }
    ];
    await Future.delayed(
        const Duration(seconds: 1)); // just to simulate fetching time

    final List<Category> listOfCategories = jsonData.map((category) {
      return Category(
        name: category["name"],
        image: category["image"],
        subcategories: (category["subcategories"] as List<dynamic>)
            .map((subcategoryData) => Subcategory(
                  name: subcategoryData["name"],
                  imageUrl:
                      "assets/images/laptop.png", //Later  Replace with the actual image URL
                ))
            .toList(),
      );
    }).toList();

    return listOfCategories;
  }
}
