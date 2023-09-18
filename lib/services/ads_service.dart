import 'dart:async';

import 'package:e_commerce/models/ads.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
class AdsService{
  late Map listOfHits;
  late List listOfImage;
  late PhotosModel model;
  List<dynamic> jsonData = [

        {
          "id": 0,
          "largeImageURL": "https://pixabay.com/get/g504c0f0a63ba6d6397e8f7886f3377dec9e4e355fc2594625150a7e3ed6870c9397100610a5b7e39ded2700958f97100c9131dc9b861322ead713c17010c214b_1280.jpg",

        },
        {
          "id": 1,
          "largeImageURL": "https://pixabay.com/get/ga1785fa8643a69c7540a26acddfe34cf27f530ff17534f32f5d1d70feda8af732d5308772eacbde51ff61ad70af95ac268139ae18bb80e79cc3721ee5848c0e5_1280.jpg",

        },
        {
          "id": 2,
          "largeImageURL": "https://pixabay.com/get/gcadd89f74920a86e11639ee37dd045522ee5e61350da1712d58cb15626e64345dd589620aec2a019b5505427ac0e6c9658264958ab8901cbbdb2d9123bf342f4_1280.jpg",

        },
        {
          "id": 3,
          "largeImageURL": "https://pixabay.com/get/ge4b3044e0f4b4164a3f6c5e8b93e7f1c0d03216b9934057dfda5a7f91fb2fcc648b1997e74e74239183a5af20b4fa31aead8a1a45bd05e20a524f07658a67e07_1280.jpg",

        },
        {
          "id": 4,
          "largeImageURL": "https://pixabay.com/get/gfdcf376505eb649e23906a3b35d93c76e5f9670c8e77c4a09ce1ef78fad3ad42341c7a0d5835c9bbb9625c2cc93eb5e7e68fa95fe217fc46a1465d64d14878a0_1280.jpg",

        },
        {
          "id": 5,
          "largeImageURL": "https://pixabay.com/get/g0a35b4b6d958f06b28e5219c95af85d1eaec4abce676e2e050c608363d503fbf88ffadbce334fbfa69387d6e80272f2548a9ec58ed49f89a946f309f11e2b97d_1280.jpg",
        }

  ];
  Future<List<PhotosModel>> getApiImage() async {
    // var url = Uri.parse("https://pixabay.com/api/?key=39484012-a743ede62ecceaaa82c68aed9&q=yellow+flowers&image_type=photo");
    // final res = await http.get(url);
    // listOfHits = json.decode(res.body);
    // listOfImage = listOfHits['hits'];

    final List<PhotosModel> listOfImages = jsonData.map((image) {
      return PhotosModel(
          largeImageURL: image['largeImageURL']
      );
    }).toList();
    // print("====RESPONSE@@@@@@@@@@22==========================${listOfImages}==============================================");

    return listOfImages;

    print("====RESPONSE222222222==========================${listOfImages[0]}==============================================");
  }



}
