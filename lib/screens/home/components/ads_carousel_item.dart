import 'dart:convert';
import 'package:e_commerce/services/ads_service.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AdsCarouselItem extends StatefulWidget {
  var i;

  AdsCarouselItem({super.key, required this.i});

  @override
  State<AdsCarouselItem> createState() => _AdsCarouselItemState();
}

class _AdsCarouselItemState extends State<AdsCarouselItem> {
  var urlImages;
  AdsService service = AdsService();

  @override
  void initState() {
    service.getApiData();
    // fetchData();
    getApiData();
    super.initState();
  }

  void getApiData() async {
    var url = Uri.parse(
        "https://api.unsplash.com/photos/?per_page=6&client_id=VcUQBBxNVlkYUw-WPc1p2NWFPdKzyL3dylu4kZjw-Ck");
    final res = await http.get(url);
    setState(() {
      urlImages = jsonDecode(res.body);
    });
  }
  late Map mapResponse;
  late List lisofImage;
  Future fetchData()async
  {
    var url = Uri.parse('https://www.thegrowingdeveloper.org/apiview?id=2');
    http.Response response;
    response = await http.get(Uri.parse('https://www.thegrowingdeveloper.org/apiview?id=2'));
    if(response.statusCode ==2){
      setState(() {
        mapResponse = json.decode(response.body);
        lisofImage = mapResponse['facts'];
        print("FAACTS====================   ${lisofImage}    S====================");
        print("FAACTS====================    ${lisofImage[0]['image_url']}  S====================");
      });
    }
  }  @override
  Widget build(BuildContext context) {

    return Center(
      child: urlImages == null
          ? const CircularProgressIndicator(
              color: AppColors.primary,
            )
          : Container(
              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: NetworkImage(urlImages[widget.i]['urls']['full']),
                      fit: BoxFit.cover))),
    );
  }
}
