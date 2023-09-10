import 'package:e_commerce/models/ads.dart';
import 'package:e_commerce/services/ads_service.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:http/http.dart' as http;
import 'dart:convert';
class AdsCarouselItem extends StatefulWidget {
  var i;
  AdsCarouselItem({super.key, required this.i});

  @override
  State<AdsCarouselItem> createState() => _AdsCarouselItemState();
}

class _AdsCarouselItemState extends State<AdsCarouselItem> {
  var urlImages;
  @override
  void initState() {
    getApiData();
    super.initState();
  }

  void getApiData()async{
    var url = Uri.parse("https://api.unsplash.com/photos/?per_page=30&client_id=VcUQBBxNVlkYUw-WPc1p2NWFPdKzyL3dylu4kZjw-Ck");
    final res = await http.get(url);
    setState(() {
      urlImages = jsonDecode(res.body);
    });
  }
 @override
  Widget build(BuildContext context) {
   print('==========================================================================${urlImages}===================================================================================================================');

     return Center(
      child:  urlImages==null?CircularProgressIndicator(color: AppColors.primary,):Container(
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: NetworkImage(
                      urlImages[widget.i]['urls']['full']
                  ),
                  fit:BoxFit.cover
              )
          )
      ),
    );
  }
}


