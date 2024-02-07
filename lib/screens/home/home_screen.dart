import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/pull_to_refresh.dart';
import 'package:e_commerce/models/ads.dart';
import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/screens/home/sections/ads_carousel.dart';
import 'package:e_commerce/screens/home/sections/best_deals.dart';
import 'package:e_commerce/screens/home/sections/category_section.dart';
import 'package:e_commerce/screens/home/sections/essential.dart';
import 'package:e_commerce/screens/home/sections/populars.dart';
import 'package:e_commerce/screens/home/sections/subcategory_section.dart';
import 'package:e_commerce/services/ads_service.dart';
import 'package:e_commerce/services/category_service.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:e_commerce/utils/update_manager.dart';
import 'package:flutter/material.dart';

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
  }

  Future<dynamic> fetchData() async {
    try {
      UpdateManager um = UpdateManager();
      um.showUpdateDialog(context);
      final promotionService = PromotionService();
      final itemService = ItemService();
      final categoryService = CategoryService();
      final promotionsData = await promotionService.fetchPromotions();
      final itemTopDeals = await itemService.fetchItemsWithBestDeals();
      final itemPopular = await itemService.fetchItemsWithPopularity();
      final itemEssential = await itemService.fetchItemsWithEssentials();
      final categoryData = await categoryService.fetchCategories();
      final topBrand = await categoryService.fetchTopBrands();
      return [
        itemTopDeals,
        itemPopular,
        itemEssential,
        categoryData,
        promotionsData,
        topBrand
      ];
    } catch (error) {
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const MainAppBar(hasBackButton: false, hasCartIcon: false),
        body: FutureBuilder(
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
              return buildHomePage(
                  snapshot.data[0] as List<Item>,
                  snapshot.data[1] as List<Item>,
                  snapshot.data[2] as List<Item>,
                  snapshot.data[3] as List<Category>,
                  snapshot.data[4] as List<Promotions>,
                  snapshot.data[5] as List<Subcategory>);
            }));
  }

  Widget buildHomePage(
      List<Item> bestDealItems,
      List<Item> popularItems,
      List<Item> essentialItems,
      List<Category> categories,
      List<Promotions> promotions,
      List<Subcategory> subcategories
      ) {
    return RefreshWidget(
      child: SingleChildScrollView(
          child: Column(
        children: [
          AdsCarousel(promotions: promotions),
          CategorySection(categories: categories),
          SubcategorySection(subcategories: subcategories),
          // ThreeCategories(
          //   categories: categories,
          // ),// TODO I am not sure whether this subcategory carousel is here or not
          BestDeals(
            items: bestDealItems,
          ),
          Popular(items: popularItems),
          Essential(items: essentialItems)
        ],
      )),
      onRefresh: () async {
        setState(() {
          _future = fetchData();
        });
      },
    );
  }
}
