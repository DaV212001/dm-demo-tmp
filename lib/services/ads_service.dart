import 'dart:async';

import 'package:e_commerce/models/ads.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
class AdsService{
var i;
  Future <List<Ads>> getApiData()async{
    var url = Uri.parse("https://api.unsplash.com/photos/?per_page=30&client_id=VcUQBBxNVlkYUw-WPc1p2NWFPdKzyL3dylu4kZjw-Ck");
    final res = await http.get(url);
    return jsonDecode(res.body);
  }


}