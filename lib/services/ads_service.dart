import 'dart:async';

import 'package:e_commerce/models/ads.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
class AdsService{
  late Map listOfHits;
  late List listOfImage;
  late PhotosModel model;
  Future<List<PhotosModel>> getApiImage() async {
    var url = Uri.parse("https://pixabay.com/api/?key=39484012-a743ede62ecceaaa82c68aed9&q=yellow+flowers&image_type=photo");
    final res = await http.get(url);
    listOfHits = json.decode(res.body);
    listOfImage = listOfHits['hits'];

    final List<PhotosModel> listOfImages = listOfImage.map((image) {
      return PhotosModel(
          largeImageURL: image['largeImageURL']
      );
    }).toList();
    // print("====RESPONSE@@@@@@@@@@22==========================${listOfImages}==============================================");

    return listOfImages;

    print("====RESPONSE222222222==========================${listOfImages[0]}==============================================");
  }



}

