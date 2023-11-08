import 'dart:async';

import 'package:e_commerce/models/ads.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../utils/error_util.dart';
class PromotionService{
  Future<List<Promotions>> fetchPromotions() async {
    try {

      await ErrorUtil.checkConnection();

      final response = await http
          .get(Uri.parse('https://digitalmerkato.bhwethiopia.com/api/promotions?paginate=10&populate=true'));
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> promotionsData = jsonData["data"]["data"];
        final List<Promotions> listOfPromotions = Promotions.fromJsonList(promotionsData);
        return listOfPromotions;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }


}
