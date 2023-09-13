import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/variation.dart';
import 'package:e_commerce/screens/item/image_carousel.dart';
import 'package:e_commerce/screens/item/info.dart';
import 'package:e_commerce/screens/item/reviews.dart';
import 'package:e_commerce/screens/item/similar_items_carousel.dart';
import 'package:e_commerce/screens/item/variation_list.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class ItemScreen extends StatefulWidget {
  final Item item;

  const ItemScreen({super.key, required this.item});

  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {
  /* Later: everything for this page should be fetched here and passed down to the components
    this includes reviews and similar items as well
  */
  final List<Variation> variations = [
    Variation(
        name: "Size",
        values: ["35", "36", "37", "38", "39", "40", "41", "42", "43", "44"]),
    Variation(name: "Color", values: [
      "Green",
      "Red",
      "Black"
    ], images: [
      "assets/images/laptop.png",
      "assets/images/laptop.png",
      "assets/images/laptop.png"
    ])
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: AppColors.primary,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ItemInfo(
                title: widget.item.name,
                description: widget.item.description,
                rating: widget.item.rating,
                noOfRating: 30 //Later change to real data
                ),
            ItemImageCarousel(imageList: widget.item.imagesUrl),
            VariationList(
              variations: variations,
            ),
            const SimilarItemsCarousel(),
            const Reviews()
          ],
        ),
      ),
    );
  }
}
