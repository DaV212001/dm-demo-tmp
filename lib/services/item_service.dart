import 'dart:convert';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/services/authorization_service.dart';
import 'package:e_commerce/utils/constants.dart';
import 'package:e_commerce/utils/error_util.dart';
import 'package:http/http.dart' as http;

import '../models/category.dart';

class ItemService {
  Future<List<Item>> fetchItemsForSubcategory(int id, int pageKey) async {
    try {
      await ErrorUtil.checkConnection();
      final response = await http.get(Uri.parse(
          '${Constants.API}/sub_category/$id?page=$pageKey&populate=true&paginate=15'));
      if (response.statusCode == 200) {
        print(response.body);
        Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> products = jsonData["data"]["products"]["data"];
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
    print("Entering top deals");
    print('fetchItemsWithBestDeals');
    try {
      await ErrorUtil.checkConnection();
      final response = await http
          .get(Uri.parse('${Constants.API}/top_deals'));
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> products = jsonData["data"];
        final List<Item> listOfItems = products.map((item) {
          return Item.fromJson(item);
        }).toList();
        print("Going out of top deals");
        return listOfItems;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<List<Item>> fetchItemsWithPopularity() async {
    print("Entering popularity deals");
    print('fetchItemsWithPopularity');
    try {
      await ErrorUtil.checkConnection();
      final response = await http
          .get(Uri.parse('${Constants.API}/popular'));
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> products = jsonData["data"];
        final List<Item> listOfItems = products.map((item) {
          return Item.fromPopularJson(item);
        }).toList();
        print("Going out of popularity deals");
        return listOfItems;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<List<Item>> fetchItemsWithEssentials() async {
    print("Entering essentials deals");
    print('fetchItemsWithEssentials');
    try {
      await ErrorUtil.checkConnection();
      final response = await http
          .get(Uri.parse('${Constants.API}/essentials'));
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> products = jsonData["data"]["data"];
        final List<Item> listOfItems = products.map((item) {
          return Item.fromJson(item);
        }).toList();
        print("Going out of essentials deals");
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
      final response = await http.get(Uri.parse(
          '${Constants.API}/product/$id?populate=true'));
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
      final response = await http.get(
          Uri.parse('${Constants.API}/search?search=$query&page=$pageKey&paginate=15'));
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


  Future<bool> addReview(Review review, int itemId) async {
    try {
      await ErrorUtil.checkConnection();
      final access_token = await AuthService.getAuthorizationToken();

      String requestBody = jsonEncode({
        "product_id": itemId,
        "rating": review.rating,
        "title": review.title,
        "body": review.body,
      });
      print("=================================================");
      print("requestBody $requestBody");
      print("=================================================");
      final response = await http.post(
        Uri.parse('${Constants.API}/create_review_rate'),
        headers: {
          "Content-type": "application/json",
          'Authorization': 'Bearer $access_token',
        },
        body: requestBody,
      );
      print("=================================================");
      print("response ${response.body}");
      print("=================================================");

      if (response.statusCode == 200) {
        return true;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }
}
