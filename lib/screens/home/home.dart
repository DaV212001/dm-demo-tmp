import 'package:e_commerce/screens/home/categories_carousel.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {

    return const SingleChildScrollView(
      child: Column(
        children: [
          CategoryCarousel()
        ],
      ),
    );
  }
}
