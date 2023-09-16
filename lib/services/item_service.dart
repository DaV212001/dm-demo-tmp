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

  Future<Item> fetchItemById(int id) async {//Later replace fake data
    final response =
    await http.get(Uri.parse('https://dummyjson.com/products/$id'));

    if (response.statusCode == 200) {
      final dynamic jsonData = json.decode(response.body);

      final List<dynamic> dynamicImages = jsonData["images"];
      final List<String> images = dynamicImages.map((dynamic image) {
        return image.toString();
      }).toList();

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
        imagesUrl: images,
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
              price: jsonData["price"].toDouble() + 20,
              images: images
          ),
          ItemVariation(
              measurements: [
                Measurement(value: "512", unit: "MB"),
                Measurement(value: "10", unit: "inch"),
                Measurement(value: "Yellow")
              ],
              quantity: 2,
              price: jsonData["price"].toDouble() + 20,
              images: images
          ),
          ItemVariation(
              measurements: [
                Measurement(value: "6", unit: "GB"),
                Measurement(value: "10", unit: "inch"),
                Measurement(value: "Yellow")
              ],
              quantity: 2,
              price: jsonData["price"].toDouble() + 20,
              images: images
          ),
          ItemVariation(
              measurements: [
                Measurement(value: "6", unit: "GB"),
                Measurement(value: "10", unit: "inch"),
                Measurement(value: "Blue")
              ],
              quantity: 2,
              price: jsonData["price"].toDouble() + 20,
              images: images
          ),
          ItemVariation(
              measurements: [
                Measurement(value: "12", unit: "GB"),
                Measurement(value: "10", unit: "inch"),
                Measurement(value: "Green")
              ],
              quantity: 2,
              price: jsonData["price"].toDouble() + 20,
              images: images
          ),
          ItemVariation(
              measurements: [
                Measurement(value: "1", unit: "TB"),
                Measurement(value: "13", unit: "inch"),
                Measurement(value: "Green")
              ],
              quantity: 2,
              price: jsonData["price"].toDouble() + 20,
              images: images
          )
        ],
      );
      return itemData;
    } else {
      throw Exception('Failed to load data');
    }
  }
}
