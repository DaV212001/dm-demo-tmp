import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/screens/home/category_carousel.dart';
import 'package:e_commerce/services/category_service.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class ThreeCategories extends StatefulWidget {
  const ThreeCategories({super.key});

  @override
  State<ThreeCategories> createState() => _ThreeCategoriesState();
}

class _ThreeCategoriesState extends State<ThreeCategories> {
  List<Category> categories =  [];

  @override
  void initState() {
    super.initState();
    _fetchDataAndMapToCategory();
  }

  Future<void> _fetchDataAndMapToCategory() async {
    try {
      final CategoryService service = CategoryService();
      final data = await service.fetchCategories();
      setState(() {
        categories = data;
      });
    } catch (error) {
      print('Error: $error');
    }
  }
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: ScreenUtils.isTablet(context) ? 650 : 600,
      child: ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          itemExtent: ScreenUtils.isTablet(context) ? 210 :200,
          itemBuilder: (BuildContext context, int index) {
            return CategoryCarousel(category: categories[index]);
          }
      ),
    );
  }
}
