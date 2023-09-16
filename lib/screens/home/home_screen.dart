import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/screens/home/sections/best_deals.dart';
import 'package:e_commerce/screens/home/sections/subcategories_carousel.dart';
import 'package:e_commerce/screens/home/sections/three_categories.dart';
import 'package:e_commerce/services/category_service.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:e_commerce/services/subcategory_service.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/screens/home/sections/ads_carousel.dart';
import 'package:e_commerce/screens/home/sections/custom_search_bar.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<Item> bestDealItems = [];
  late List<Category> categories =  [];
  late List<Subcategory> subcategories = [];

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    try {
      final itemService = ItemService();
      final categoryService = CategoryService();
      final subcategoryService = SubcategoryService();

      final itemData = await itemService.fetchItemsWithBestDeals();
      final categoryData = await categoryService.fetchCategories();
      final subcategoryData = await subcategoryService.fetchSubcategories();

      setState(() {
        bestDealItems = itemData;
        categories = categoryData;
        subcategories = subcategoryData;
      });
    } catch (error) {
      print('Error: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const AdsCarousel(),
          CustomSearchBar(),
          SubcategoryCarousel(subcategories: subcategories,),
          ThreeCategories(categories: categories,),
          BestDeals(items: bestDealItems,),
        ],
      ),
    );
  }
}
