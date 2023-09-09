import 'package:e_commerce/screens/home/best_deals.dart';
import 'package:e_commerce/screens/home/subcategories_carousel.dart';
import 'package:e_commerce/screens/home/three_categories.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return const SingleChildScrollView(
      child: Column(
        children: [
          SubcategoryCarousel(),
          ThreeCategories(),
          BestDeals(),
        ],
      ),
    );
  }
}
