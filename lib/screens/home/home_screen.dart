import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/screens/home/sections/ads_carousel.dart';
import 'package:e_commerce/screens/home/sections/best_deals.dart';
import 'package:e_commerce/screens/home/sections/three_categories.dart';
import 'package:e_commerce/services/category_service.dart';
import 'package:e_commerce/services/item_service.dart';
// import 'package:e_commerce/utils/update_manager.dart';
import 'package:flutter/material.dart';

import '../../utils/update_manager.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future? _future;

  @override
  void initState() {
    super.initState();
    _future = fetchData();
    UpdateManager um = UpdateManager();
    um.showUpdateDialog(context);
  }

  Future<dynamic> fetchData() async {
    print("Fetch");
    try {
      print("1");
      final itemService = ItemService();
      print("2");
      final categoryService = CategoryService();
      print("3");
      final itemData = await itemService.fetchItemsWithBestDeals();
      print("7");
      final categoryData = await categoryService.fetchCategories();
      print("8");
      return [itemData, categoryData];
    } catch (error) {
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: _future,
        builder: (context, AsyncSnapshot<dynamic> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Loading();
          }
          if (snapshot.hasError) {
            return Center(
                child: ErrorCard(
              errorType: snapshot.error.toString(),
              refresh: () {
                setState(() {
                  _future = fetchData();
                });
              },
            ));
          }
          return buildHomePage(snapshot.data[0] as List<Item>,
              snapshot.data[1] as List<Category>);
        });
  }

  Widget buildHomePage(List<Item> bestDealItems, List<Category> categories) {
    return Scaffold(
      appBar: const MainAppBar(
        hasCartIcon: false,
        hasBackButton: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AdsCarousel(),
            BestDeals(
              items: bestDealItems,
            ),
            ThreeCategories(
              categories: categories,
            ),
          ],
        ),
      ),
    );
  }
}
