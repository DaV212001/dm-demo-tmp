import 'dart:async';

import 'package:e_commerce/models/ads.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
class AdsService{
  var i;
  Future<List<Ads>> getApiData()async{
    var uri = Uri.parse("https://api.unsplash.com/photos/?per_page=6&client_id=VcUQBBxNVlkYUw-WPc1p2NWFPdKzyL3dylu4kZjw-Ck");
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      List jsonDataa = json.decode(response.body);

      print("jsonDataq1234================ ${jsonDataa}===============================");

      Map mappedJson = jsonDataa[0];
      Map urls = mappedJson['urls'];
      String full = urls['full'];
      print("mappedJson================ ${full}      done===============================");
      final Map<String, dynamic> jsonData = json.decode(response.body);
      final List<String> products = jsonData['urls']['full'];
      print("jsonData================ ${jsonData['urls']['full']}===============================");
      final List<Ads> listOfItems = products.map((item) {
        return Ads(
            full: item
        );
      }).toList();
      print("================listOfItems============${listOfItems}==============================");
      return listOfItems;
    } else {
      throw Exception('Failed to load data');
    }
  }



}

