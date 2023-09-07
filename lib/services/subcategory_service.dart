import 'dart:convert';
import 'package:e_commerce/models/subcategory.dart';
import 'package:http/http.dart' as http;

class SubcategoryService {
  Future<List<Subcategory>> fetchSubcategories() async {
    final response =
    await http.get(Uri.parse('https://dummyjson.com/products/categories'));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);

      final listOfSubcategories = data.map((item) {
        return Subcategory(
          name: item.toString(),
          imageUrl:
          "assets/images/laptop.png", //LATER: THIS WILL BE CHANGED TO A NETWORK URL
        );
      }).toList();

      return listOfSubcategories;
    } else {
      throw Exception('Failed to load data');
    }
  }
}
