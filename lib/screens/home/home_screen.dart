import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/screens/home/sections/best_deals.dart';
import 'package:e_commerce/screens/home/sections/custom_search_bar.dart';
import 'package:e_commerce/screens/home/sections/three_categories.dart';
import 'package:e_commerce/services/category_service.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<Item> bestDealItems = [];
  late List<Category> categories = [];

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    try {
      final itemService = ItemService();
      final categoryService = CategoryService();

      final itemData = await itemService.fetchItemsWithBestDeals();
      final categoryData = await categoryService.fetchCategories();

      setState(() {
        bestDealItems = itemData;
        categories = categoryData;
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
          // const AdsCarousel(),
          CustomSearchBar(),
          BestDeals(
            items: bestDealItems,
          ),
          ThreeCategories(
            categories: categories,
          ),
        ],
      ),
    );
  }
}
