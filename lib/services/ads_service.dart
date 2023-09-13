// import 'dart:async';
//
// import 'package:e_commerce/models/ads.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// class AdsService{
//   var i;
//   Future <List<Ads>> getApiData()async{
//     var uri = Uri.parse("https://api.unsplash.com/photos/?per_page=30&client_id=VcUQBBxNVlkYUw-WPc1p2NWFPdKzyL3dylu4kZjw-Ck");
//     final res = await http.get(uri);
//     final body = res.body;
//     final json = jsonDecode(body);
//     // final result = json[0] as List<dynamic>;
//     // final transformation = result.map((e){
//     //   return Ads(
//     //       full: e["full"]
//     //   );
//     // }).toList();
//     // return transformation;
//   }
//
// }