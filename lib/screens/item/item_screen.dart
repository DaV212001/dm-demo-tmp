import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/screens/item/reviews.dart';
import 'package:e_commerce/screens/item/similar_items_carousel.dart';
import 'package:flutter/material.dart';

class ItemScreen extends StatefulWidget {
  final Item item;
  const ItemScreen({super.key, required this.item});

  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: Colors.black, // Change the color to your desired color
        ),
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            SimilarItemsCarousel(),
            Reviews()
          ],
        ),
      ),
    );
  }
}
