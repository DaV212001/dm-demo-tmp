import 'dart:convert';
import 'package:e_commerce/models/item.dart';
import 'package:http/http.dart' as http;

class ItemService {
  Future<List<Item>> fetchItemsByCategory(String category) async {
    final response = await http.get(Uri.parse('https://dummyjson.com/products/category/$category'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);
      final List<dynamic> products = jsonData["products"];
      final List<Item> listOfItems = products.map((item) {
        return Item(
          name: item["title"],
          description: item["description"],
          price: item["price"].toDouble(),
          discountPrice: item["price"] * item["discountPercentage"] / 100,
          rating: item["rating"].toDouble(),
          thumbnailUrl: item["thumbnail"],
          imagesUrl: List<String>.from(item["images"]),
        );
      }).toList();
      return listOfItems;
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<List<Item>> fetchItemsWithBestDeals() async {
    final response = await http.get(Uri.parse('https://dummyjson.com/products/?limit=16'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);
      final List<dynamic> products = jsonData["products"];
      final List<Item> listOfItems = products.map((item) {
        return Item(
          name: item["title"],
          description: item["description"],
          price: item["price"].toDouble(),
          discountPrice: item["price"] * item["discountPercentage"] / 100,
          rating: item["rating"].toDouble(),
          thumbnailUrl: item["thumbnail"],
          imagesUrl: List<String>.from(item["images"]),
        );
      }).toList();
      return listOfItems;
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<List<Item>> fetchSimilarItems() async {
    final response = await http.get(Uri.parse('https://dummyjson.com/products/?limit=5'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);
      final List<dynamic> products = jsonData["products"];
      final List<Item> listOfItems = products.map((item) {
        return Item(
          name: item["title"],
          description: item["description"],
          price: item["price"].toDouble(),
          discountPrice: item["price"] * item["discountPercentage"] / 100,
          rating: item["rating"].toDouble(),
          thumbnailUrl: item["thumbnail"],
          imagesUrl: List<String>.from(item["images"]),
        );
      }).toList();
      return listOfItems;
    } else {
      throw Exception('Failed to load data');
    }
  }
}
