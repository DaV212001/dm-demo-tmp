import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/utils/error_util.dart';

import '../models/subcategory.dart';

class CategoryService {
  Future<List<Category>> fetchCategories() async {
    try {
      await ErrorUtil.checkConnection();
      List<dynamic> jsonData = [
        {
          "name": "Electronics",
          "image": "https://picsum.photos/id/0/300/200",
          "subcategories": [
            {"name": "laptops", "image": "https://picsum.photos/id/0/300/200"},
            {
              "name": "smartphones",
              "image": "https://picsum.photos/id/160/300/200"
            }
          ]
        },
        {
          "name": "Fashion",
          "image": "https://picsum.photos/id/0/300/200",
          "subcategories": [
            {
              "name": "fragrances",
              "image": "https://picsum.photos/id/3/300/200"
            },
            {"name": "tops", "image": "https://picsum.photos/id/4/300/200"},
            {
              "name": "fragrances",
              "image": "https://picsum.photos/id/5/300/200"
            },
            {
              "name": "womens-dresses",
              "image": "https://picsum.photos/id/6/300/200"
            },
            {
              "name": "womens-shoes",
              "image": "https://picsum.photos/id/21/300/200"
            },
            {
              "name": "mens-shirts",
              "image": "https://picsum.photos/id/7/300/200"
            },
            {
              "name": "mens-shoes",
              "image": "https://picsum.photos/id/9/300/200"
            },
            {
              "name": "mens-watches",
              "image": "https://picsum.photos/id/10/300/200"
            },
            {
              "name": "womens-watches",
              "image": "https://picsum.photos/id/11/300/200"
            },
            {
              "name": "womens-bags",
              "image": "https://picsum.photos/id/12/300/200"
            },
            {
              "name": "womens-jewellery",
              "image": "https://picsum.photos/id/13/300/200"
            },
            {
              "name": "sunglasses",
              "image": "https://picsum.photos/id/14/300/200"
            },
          ]
        },
        {
          "name": "Baby Kids and Toys (Others)",
          "image": "https://picsum.photos/id/0/300/200",
          "subcategories": [
            {
              "name": "groceries",
              "image": "https://picsum.photos/id/15/300/200"
            },
            {
              "name": "home-decoration",
              "image": "https://picsum.photos/id/16/300/200"
            },
            {
              "name": "furniture",
              "image": "https://picsum.photos/id/17/300/200"
            },
            {
              "name": "sunglasses",
              "image": "https://picsum.photos/id/18/300/200"
            },
            {
              "name": "automotive",
              "image": "https://picsum.photos/id/19/300/200"
            },
            {
              "name": "motorcycle",
              "image": "https://picsum.photos/id/20/300/200"
            },
            {
              "name": "lighting",
              "image": "https://picsum.photos/id/21/300/200"
            },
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
                    imageUrl: subcategoryData["image"],
                  ))
              .toList(),
        );
      }).toList();

      return listOfCategories;
    } catch (error) {
      rethrow;
    }
  }
}
