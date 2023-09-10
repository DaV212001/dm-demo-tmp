import 'package:e_commerce/screens/home/best_deals.dart';
import 'package:e_commerce/screens/home/subcategories_carousel.dart';
import 'package:e_commerce/screens/home/three_categories.dart';
import 'package:flutter/material.dart';

import 'package:e_commerce/screens/home/ads_carousel.dart';
import 'package:e_commerce/screens/home/custom_search_bar.dart';

class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return SingleChildScrollView(
      child: Column(
        children: [
          AdsCarousel(),
          CustomSearchBar(),
          SubcategoryCarousel(),
          ThreeCategories(),
          BestDeals(),
        ],
      ),
    );
  }
}
