import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/screens/home/sections/ads_carousel.dart';
import 'package:e_commerce/screens/home/sections/best_deals.dart';
import 'package:e_commerce/screens/home/sections/three_categories.dart';
import 'package:e_commerce/services/category_service.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../components/app_bar_cart_icon.dart';
import '../../components/app_bar_search_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future? _future;

  @override void initState() {
    super.initState();
    _future = fetchData();
  }

  Future<dynamic> fetchData() async {
    try {
      final itemService = ItemService();
      final categoryService = CategoryService();
      final itemData = await itemService.fetchItemsWithBestDeals();
      final categoryData = await categoryService.fetchCategories();
      return [itemData, categoryData];
    } catch (error) {
      rethrow;
    }
  }

  @override Widget build(BuildContext context) {
    return FutureBuilder(
        future: _future, builder: (context, AsyncSnapshot<dynamic> snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(
            child: SpinKitCubeGrid(
              color: AppColors.primary,
              size: 100,
            ));
      }
      if (snapshot.hasError) {
        return Center(child: Text("${snapshot.error}")); //Later make an error widget
      }
       return buildHomePage(snapshot.data[0] as List<Item>, snapshot.data[1] as List<Category>);
    });
  }

  Widget buildHomePage(List<Item> bestDealItems, List<Category> categories) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: AppColors.primary,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        title: GestureDetector(
          onTap: () {
            // Later go to search page
          },
          child: const AppBarSearchBar(),
        ),
        actions: const [
          AppBarIcon(//Later use actual numbers
            icon: Icon(
              Icons.notifications_none_outlined,
              color: Colors.black,
              size: 38,
            ),
            number: 3,
          ),
          AppBarIcon(
            icon: Icon(
              Icons.shopping_cart_outlined,
              color: Colors.black,
              size: 40,
            ),
            number: 1,
          )
        ],
      ),
      body: SingleChildScrollView(child: Column(children: [
        const AdsCarousel(),
        BestDeals(items: bestDealItems,),
        ThreeCategories(categories: categories,),
      ],),),
    );
  }
}