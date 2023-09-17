import 'dart:convert';
import 'package:e_commerce/services/ads_service.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../../models/ads.dart';

class AdsCarouselItem extends StatefulWidget {
  var i;

  AdsCarouselItem({super.key, required this.i});

  @override
  State<AdsCarouselItem> createState() => _AdsCarouselItemState();
}

class _AdsCarouselItemState extends State<AdsCarouselItem> {
  List<PhotosModel> images =  [];

  Future<void> fetchImages() async {
    try {
      final AdsService service = AdsService();
      final data = await service.getApiImage();
      setState(() {
        images = data;
      });
    } catch (error) {
      print('Error: $error');
    }
  }
  @override
  void initState() {
    fetchImages();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Center(
      child: images == null
          ? const CircularProgressIndicator(
              color: AppColors.primary,
            )
          : Container(
              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: NetworkImage(images[widget.i].largeImageURL),
                      fit: BoxFit.cover))),
    );
  }
}
