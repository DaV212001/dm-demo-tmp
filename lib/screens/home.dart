import 'package:e_commerce/components/circular_category_card.dart';
// import 'package:e_commerce/components/double_decker_carousel.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        CircularCategoryCard(
          title: "Laptops",
          image: "assets/images/laptop.png",
        ),
      ],
    );
  }
}
