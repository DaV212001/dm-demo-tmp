import 'package:e_commerce/screens/home/sections/best_deals.dart';
import 'package:e_commerce/screens/home/sections/subcategories_carousel.dart';
import 'package:e_commerce/screens/home/sections/three_categories.dart';
import 'package:flutter/material.dart';

import 'package:e_commerce/screens/home/sections/ads_carousel.dart';
import 'package:e_commerce/screens/home/sections/custom_search_bar.dart';

class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Later fetch everything here and pass it down

    return SingleChildScrollView(
      child: Column(
        children: [
          const AdsCarousel(),
          CustomSearchBar(),
          const SubcategoryCarousel(),
          const ThreeCategories(),
          const BestDeals(),
        ],
      ),
    );
  }
}
