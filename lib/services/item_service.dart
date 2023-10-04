import 'dart:convert';

import 'package:e_commerce/models/extra.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/item_type.dart';
import 'package:e_commerce/models/item_variation.dart';
import 'package:e_commerce/models/measurement.dart';
import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/utils/error_util.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ItemService {
  Future<List<Item>> fetchItemsForSubcategory(
      String subcategory, int pageKey) async {
    try {
      await ErrorUtil.checkConnection();
      final response = await http.get(
          Uri.parse('https://dummyjson.com/products/category/$subcategory'));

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
        throw Exception(response.statusCode.toString());
      }
    } catch(error) {
      rethrow;
    }
  }

  Future<List<Item>> fetchItemsWithBestDeals() async {
    try {
      await ErrorUtil.checkConnection();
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
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<List<Item>> fetchSimilarItems() async {
    try {
      await ErrorUtil.checkConnection();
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
            price: item["price"].toDouble(),
            rating: item["rating"].toDouble(),
          );
        }).toList();
        return listOfItems;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<Item> fetchItemById(int id) async {
    try {
      await ErrorUtil.checkConnection();
      //Later replace fake data
      print("started fetching item by Id");
      final response =
          await http.get(Uri.parse('https://dummyjson.com/products/$id'));

      print("got response");
      if (response.statusCode == 200) {
        print("got 200 response");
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
              jsonData["discountPercentage"].toDouble() /
              100,
          description: jsonData["description"],
          noOfRating: 30,
          imagesUrl: images,
          quantity: 20,
          itemType: ItemType(
              name: jsonData["category"],
              variationFields: ["Ram", "Screen Size", "Color"]),
          itemVariations: [
            ItemVariation(
                measurements: [
                  Measurement(value: "2", unit: "GB"),
                  Measurement(value: "15", unit: "inch"),
                  Measurement(value: "Gray"),
                ],
                quantity: 10,
                price: jsonData["price"].toDouble() + 20,
                images: images),
            ItemVariation(
                measurements: [
                  Measurement(value: "512", unit: "MB"),
                  Measurement(value: "10", unit: "inch"),
                  Measurement(value: "Yellow")
                ],
                quantity: 2,
                price: jsonData["price"].toDouble() + 50,
                images: images),
            ItemVariation(
                measurements: [
                  Measurement(value: "6", unit: "GB"),
                  Measurement(value: "10", unit: "inch"),
                  Measurement(value: "Yellow")
                ],
                quantity: 2,
                price: jsonData["price"].toDouble() + 100,
                images: images),
            ItemVariation(
                measurements: [
                  Measurement(value: "6", unit: "GB"),
                  Measurement(value: "10", unit: "inch"),
                  Measurement(value: "Blue")
                ],
                quantity: 2,
                price: jsonData["price"].toDouble() + 20,
                images: images),
            ItemVariation(
                measurements: [
                  Measurement(value: "12", unit: "GB"),
                  Measurement(value: "10", unit: "inch"),
                  Measurement(value: "Green")
                ],
                quantity: 2,
                price: jsonData["price"].toDouble() + 550,
                images: images),
            ItemVariation(
                measurements: [
                  Measurement(value: "1", unit: "TB"),
                  Measurement(value: "13", unit: "inch"),
                  Measurement(value: "Green")
                ],
                quantity: 2,
                price: jsonData["price"].toDouble() + 1110,
                images: images)
          ],
          extras: [
            Extra(
              icon: Icons.insert_drive_file_outlined,
              title: "Specifications",
              description: "Brand, Express Delivery, Model",
              body: """
                - Size : 
                - Brand : 
                - Colors:""",
            ),
            Extra(
              icon: Icons.local_shipping_outlined,
              title: "Delivery Option",
              description: "Paid Delivery for BR25",
              body: "",
            ),
            Extra(
              icon: Icons.shield_outlined,
              title: "Services",
              description: "Warranty Available and 7-day returns",
              body: "",
            ),
            Extra(
              icon: Icons.payment,
              title: "Payment Option",
              description: "Credit Card, Mobile Money, Loans, Cash",
              body: "",
            ),
          ],
          reviews: [
            Review(
              title: "Great product",
              user: User(
                firstName: "Eve",
                lastName: "Holt",
                profilePicture: "https://reqres.in/img/faces/4-image.jpg",
              ),
              rating: 5,
              time: DateTime.parse("2023-09-07 15:30"),
              body:
                  "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla a ligula eu tellus iaculis vehicula. Sed non ex eu arcu euismod viverra. Integer quis mauris nec velit malesuada interdum vel id mi. Nulla facilisi. Praesent varius leo vel augue efficitur facilisis. Aenean sit amet libero nec nunc iaculis ullamcorper in vel dui.",
            ),
            Review(
              title: "Excellent choice",
              user: User(
                firstName: "Emma",
                lastName: "Wong",
                profilePicture: "https://reqres.in/img/faces/3-image.jpg",
              ),
              rating: 4,
              time: DateTime.parse("2023-09-06 14:45"),
              body:
                  "This is a really good product. Sed cursus quam eu sagittis varius. Sed at orci eu massa convallis hendrerit. Integer hendrerit, leo vel scelerisque auctor, est felis tempor arcu, a convallis tortor dolor non dolor.",
            ),
            Review(
              title: "Not so great",
              user: User(
                firstName: "Janet",
                lastName: "Weaver",
                profilePicture: "https://reqres.in/img/faces/2-image.jpg",
              ),
              rating: 2,
              time: DateTime.parse("2023-09-05 11:20"),
              body:
                  "I expected better quality for the price. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Quisque feugiat quam eu nisl luctus rhoncus. In at dui vestibulum, auctor odio ac, posuere elit. Cras ultrices, libero in facilisis finibus, felis turpis convallis sapien, ut euismod velit libero in justo.",
            ),
          ],
          similarProducts: await fetchSimilarItems(),
        );
        return itemData;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<List<Item>> fetchItemBySearch(String query, int pageKey) async {
    try {
      await ErrorUtil.checkConnection();
      final response = await http
          .get(Uri.parse('https://dummyjson.com/products/search?q=$query'));
      print("data fetched");
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> products = jsonData["products"];
        final List<Item> listOfItems = products.map((item) {
          return Item(
            id: item["id"],
            name: item["title"],
            thumbnailUrl: item["thumbnail"],
            price: item["price"].toDouble(),
            rating: item["rating"].toDouble(),
          );
        }).toList();
        return listOfItems;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<void> addReview(Review review, int itemId) async {
    try {
      await ErrorUtil.checkConnection();
      final response = await http
          .get(Uri.parse('https://dummyjson.com/products/search?q='));
      if (response.statusCode == 200) {
        print("review added");
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }
}
