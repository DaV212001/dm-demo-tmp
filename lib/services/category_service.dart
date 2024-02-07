import 'dart:convert';
import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/utils/constants.dart';
import 'package:e_commerce/utils/error_util.dart';
import 'package:http/http.dart' as http;


class CategoryService {
  Future<List<Category>> fetchCategories() async {
    try {
      await ErrorUtil.checkConnection();
      final response =
      await http.get(Uri.parse('${Constants.API}/all_categories'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        print(response.body);
        List<Category> listOfCategories = Category.jsonToCategories(
            jsonData);
        // listOfCategories =
        //     Category.convertJsonToCategories(jsonData);
        return listOfCategories;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      print(error);
      rethrow;
    }
  }

  Future<List<Subcategory>> fetchTopBrands() async {
    try {
      await ErrorUtil.checkConnection();
      final response =
      await http.get(Uri.parse('${Constants.API}/top_brand?paginate=10'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        print(response.body);
        List<Subcategory> subcategories = [];
        if (jsonData.containsKey('data')) {
          var subcategoryData = jsonData['data'];
          subcategories = List<Subcategory>.from(
              subcategoryData.map((subcategory) => Subcategory.fromSubcategoryJson(subcategory)));
        }
        return subcategories;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      print(error);
      rethrow;
    }
  }
  Future<List<Item>> fetchItemByCategoryId(int categoryId, int pageKey) async {
    try {
      await ErrorUtil.checkConnection();
      final response = await http.get(Uri.parse(
          '${Constants.API}/product_by_category/${categoryId}?page=${pageKey}'));
      if (response.statusCode == 200) {
        dynamic jsonData = json.decode(response.body);
        print("=========================================================================================================================================");
        print(jsonData);
        final List<dynamic> products = jsonData["data"];
        final List<Item> listOfItems = products.map((item) {
          return Item.fullFromCategoryJson(item);
        }).toList();
        return listOfItems;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }
}
