import 'dart:async';

import 'package:e_commerce/components/app_bar_cart_icon.dart';
import 'package:e_commerce/components/app_bar_search_bar.dart';
import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/screens/category/components/category_side_bar_card.dart';
import 'package:e_commerce/screens/category/components/subcategory_circular_card.dart';
import 'package:e_commerce/services/category_service.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class CategoryScreen extends StatefulWidget {
  final Category? category;

  CategoryScreen({super.key, this.category});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  @override
  void initState() {
    super.initState();
  }

  Future<List<Category>> fetchData() async {
    try {
      final CategoryService service = CategoryService();
      final data = await service.fetchCategories();
      return data;
    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          title: GestureDetector(
            onTap: () {
              // Later go to search page
              print("Tap detected+++++++++++++");
            },
            child: const AppBarSearchBar(),
          ),
          actions: const [
            AppBarIcon(//Later use actual numbers
              icon: Icon(
                Icons.shopping_cart_outlined,
                color: Colors.black,
                size: 40,
              ),
              number: 5,
            )
          ],
        ),
        body: FutureBuilder<List<Category>>(
          future: fetchData(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return buildCategoryScreen(snapshot.data!);
            } else if (snapshot.hasError) {
              return Center(
                  child:
                      Text("${snapshot.error}")); //Later make an error widget
            }
            return const Center(
                child: SpinKitCubeGrid(
              color: AppColors.primary,
              size: 100,
            ));
          },
        ));
  }

  int selectedIndex = 0;

  Widget buildCategoryScreen(List<Category> categories) {
    const double desiredItemWidth = 150;
    const double desiredItemHeight = 150;
    final double screenWidth = ScreenUtils.width(context);

    final int crossAxisCount = (screenWidth / desiredItemWidth).floor();
    const double childAspectRatio = desiredItemWidth / desiredItemHeight;

    return Row(
      children: [
        Container(
          width: 120,
          height: double.infinity,
          decoration: const BoxDecoration(color: AppColors.card),
          child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: categories.length,
              itemExtent: ScreenUtils.isTablet(context) ? 210 : 160,
              itemBuilder: (BuildContext context, i) {
                return Column(
                  children: [
                    CategorySideBarCard(
                      title: categories[i].name,
                      imageTitle: "assets/images/laptop.png",
                      onTap: () {
                        setState(() {
                          selectedIndex = i;
                        });
                      },
                    ),
                    Divider(
                      color: selectedIndex == i
                          ? AppColors.primary
                          : AppColors.secondary,
                      thickness: 2,
                    )
                  ],
                );
              }),
        ),
        Expanded(
          child: GridView.builder(
              itemCount: categories[selectedIndex]!.subcategories!.length!,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                childAspectRatio: childAspectRatio,
                mainAxisSpacing: ScreenUtils.isTablet(context) ? 3 : 0,
              ),
              itemBuilder: (context, j) {
                return SubcategoryCircularCard(
                  subcategory: Subcategory(
                    name: categories[selectedIndex]!.subcategories[j].name!,
                    imageUrl: "assets/images/laptop.png",
                  ),
                );
              }),
        )
      ],
    );
  }
}
