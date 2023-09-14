import 'package:e_commerce/models/extra.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/variation.dart';
import 'package:e_commerce/screens/item/extra_info.dart';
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
  final List<Extra> extras = [
    Extra(
        icon: Icons.insert_drive_file_outlined,
        title: "Specifications",
        description: "Brand, Express Delivery, Model",
        body: """
          - Size : 
          - Brand : 
          - Colors:"""),
    Extra(
        icon: Icons.local_shipping_outlined,
        title: "Delivery Option",
        description: "Paid Delivery for BR25",
        body: ""),
    Extra(
        icon: Icons.shield_outlined,
        title: "Services",
        description: "Warranty Available and 7-day returns",
        body: ""),
    Extra(
        icon: Icons.payment,
        title: "Payment Option",
        description: "Credit Card, Mobile Money, Loans, Cash",
        body: ""),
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
        title: GestureDetector(
          onTap: () {
            //Later go to search page
            print("tappppp");
          },
          child: Container(
            height: 40,
            child: TextFormField(
              keyboardType: TextInputType.text,
              decoration: const InputDecoration(
                hintText: "Search",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                prefixIcon: Icon(
                  Icons.search,
                  color: AppColors.grey,
                ),
                enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.grey),
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.grey),
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
              textAlignVertical: TextAlignVertical.bottom,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Stack(
              children: [
                IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.black,
                      size: 40,
                    )),
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary,
                    ),
                    child: const Text(
                      '5',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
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
            OtherInfo(extras: extras),
            const SimilarItemsCarousel(),
            const Reviews()
          ],
        ),
      ),
    );
  }
}
