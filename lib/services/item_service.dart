import 'dart:convert';

import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/utils/error_util.dart';
import 'package:http/http.dart' as http;

class ItemService {
  Future<List<Item>> fetchItemsForSubSubcategory(int id, int pageKey) async {
    try {
      await ErrorUtil.checkConnection();
      final response = await http.get(Uri.parse(
          'https://api.digitalmerkato.co/api/sub_sub_category/$id?page=$pageKey&populate=true'));
      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> products = jsonData["data"]["products"];
        final List<Item> listOfItems = products.map((item) {
          return Item.fromJson(item);
        }).toList();
        return listOfItems;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<List<Item>> fetchItemsWithBestDeals() async {
    try {
      await ErrorUtil.checkConnection();
      final response =
          await http.get(Uri.parse('https://api.digitalmerkato.co/api/top_deals'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> products = jsonData["data"];
        final List<Item> listOfItems = products.map((item) {
          return Item.fromJson(item);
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
      final response =
          await http.get(Uri.parse('https://api.digitalmerkato.co/api/product/$id?populate=true'));
      if (response.statusCode == 200) {
        dynamic jsonData = json.decode(response.body);
        final Item itemData = Item.fullFromJson(jsonData);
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
          .get(Uri.parse('https://api.digitalmerkato.co/api/search?search=$query'));
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> products = jsonData["data"];
        final List<Item> listOfItems = products.map((item) {
          return Item.fromJson(item);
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
      final response =
          await http.get(Uri.parse('https://dummyjson.com/products/search?q='));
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
