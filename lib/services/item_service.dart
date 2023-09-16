import 'dart:convert';

import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/item_type.dart';
import 'package:e_commerce/models/item_variation.dart';
import 'package:e_commerce/models/measurement.dart';
import 'package:http/http.dart' as http;

class ItemService {
  Future<List<Item>> fetchItemsForSubcategory(String subcategory) async {
    final response = await http
        .get(Uri.parse('https://dummyjson.com/products/category/$subcategory'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);
      final List<dynamic> products = jsonData["products"];
      final List<Item> listOfItems = products.map((item) {
        return Item(
          id: item["id"],
          name: item["title"],
          price: item["price"].toDouble(),
          rating: item["rating"].toDouble(),
          thumbnailUrl: item["thumbnail"],
        );
      }).toList();
      return listOfItems;
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<List<Item>> fetchItemsWithBestDeals() async {
    final response =
    await http.get(Uri.parse('https://dummyjson.com/products/?limit=16'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);
      final List<dynamic> products = jsonData["products"];
      final List<Item> listOfItems = products.map((item) {
        return Item(
          id: item["id"],
          name: item["title"],
          price: item["price"].toDouble(),
          rating: item["rating"].toDouble(),
          thumbnailUrl: item["thumbnail"],
        );
      }).toList();
      return listOfItems;
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<List<Item>> fetchSimilarItems() async {
    final response =
    await http.get(Uri.parse('https://dummyjson.com/products/?limit=5'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);
      final List<dynamic> products = jsonData["products"];
      final List<Item> listOfItems = products.map((item) {
        return Item(
          id: item["id"],
          name: item["title"],
          thumbnailUrl: item["thumbnail"],
        );
      }).toList();
      return listOfItems;
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<Item> fetchItemById(int id) async {
    //Later replace fake data
    final response =
    await http.get(Uri.parse('https://dummyjson.com/products/$id'));

    if (response.statusCode == 200) {
      final dynamic jsonData = json.decode(response.body);
      final Item itemData = Item(
        id: jsonData["id"],
        name: jsonData["title"],
        thumbnailUrl: jsonData["thumbnail"],
        price: jsonData["price"].toDouble(),
        rating: jsonData["rating"].toDouble(),
        discountPrice: jsonData["price"].toDouble() *
            jsonData["discountPercentage"].toDouble() / 100,
        description: jsonData["description"],
        noOfRating: 30,
        imagesUrl: jsonData.imagesUrl?.cast<String>() ?? [],
        quantity: 20,
        itemType: ItemType(
            name: jsonData["category"],
            variationFields: ["Ram","Screen Size","Color"]
        ),
        itemVariations: [
          ItemVariation(
              measurements: [
                Measurement(value: "2", unit: "GB"),
                Measurement(value: "15", unit: "inch"),
                Measurement(value: "Black"),
              ],
              quantity: 10,
              price: jsonData["price"].toDouble() + 20
          ),
          ItemVariation(
              measurements: [
                Measurement(value: "2", unit: "GB"),
                Measurement(value: "15", unit: "inch"),
                Measurement(value: "Black"),
              ],
              quantity: 2,
              price: jsonData["price"].toDouble() + 20
          ),
          ItemVariation(
              measurements: [
                Measurement(value: "2", unit: "GB"),
                Measurement(value: "15", unit: "inch"),
                Measurement(value: "Black"),
              ],
              quantity: 3,
              price: jsonData["price"].toDouble() + 20
          ),
          ItemVariation(
              measurements: [
                Measurement(value: "2", unit: "GB"),
                Measurement(value: "15", unit: "inch"),
                Measurement(value: "Black"),
              ],
              quantity: 5,
              price: jsonData["price"].toDouble() + 20
          )
        ],
      );
      return itemData;
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<Item> fetchItemByIdStatic(int id) async {
    //Later replace fake data

    final dynamic jsonData = {
      "id": 1,
      "title": "iPhone 9",
      "description": "An apple mobile which is nothing like apple",
      "price": 549,
      "discountPercentage": 12.96,
      "rating": 4.69,
      "stock": 94,
      "brand": "Apple",
      "category": "smartphones",
      "thumbnail":
      "https://i.dummyjson.com/data/products/1/thumbnail.jpg",
      "images": [
        "https://i.dummyjson.com/data/products/1/1.jpg",
        "https://i.dummyjson.com/data/products/1/2.jpg",
        "https://i.dummyjson.com/data/products/1/3.jpg",
        "https://i.dummyjson.com/data/products/1/4.jpg",
        "https://i.dummyjson.com/data/products/1/thumbnail.jpg"
      ],
    };
    final Item itemData = Item(
      id: jsonData["id"],
      name: jsonData["title"],
      thumbnailUrl: jsonData["thumbnail"],
      price: jsonData["price"].toDouble(),
      rating: jsonData["rating"].toDouble(),
      discountPrice: jsonData["price"].toDouble() *
          jsonData["discountPercentage"].toDouble() / 100,
      description: jsonData["description"],
      noOfRating: 30,
      imagesUrl: jsonData["images"],
      quantity: 20,
      itemType: ItemType(
          name: jsonData["category"],
          variationFields: ["Ram","Screen Size","Color"]
      ),
      itemVariations: [
        ItemVariation(
            measurements: [
              Measurement(value: "2", unit: "GB"),
              Measurement(value: "15", unit: "inch"),
              Measurement(value: "Gray"),
            ],
            quantity: 10,
            price: jsonData["price"].toDouble() + 20
        ),
        ItemVariation(
            measurements: [
              Measurement(value: "2", unit: "GB"),
              Measurement(value: "10", unit: "inch"),
              Measurement(value: "Yellow"),
            ],
            quantity: 2,
            price: jsonData["price"].toDouble() + 20
        ),
        ItemVariation(
            measurements: [
              Measurement(value: "2", unit: "GB"),
              Measurement(value: "12", unit: "inch"),
              Measurement(value: "Black"),
            ],
            quantity: 3,
            price: jsonData["price"].toDouble() + 20
        ),
        ItemVariation(
            measurements: [
              Measurement(value: "3", unit: "GB"),
              Measurement(value: "15", unit: "inch"),
              Measurement(value: "Blue"),
            ],
            quantity: 5,
            price: jsonData["price"].toDouble() + 20
        )
      ],
    );
    return itemData;
  }
}
