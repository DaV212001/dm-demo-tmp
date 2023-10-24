import 'dart:async';

import 'package:e_commerce/components/category/category_side_bar_card.dart';
import 'package:e_commerce/components/category/subcategory_circular_card.dart';
import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/services/category_service.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/utils/update_manager.dart';

class CategoryScreen extends StatefulWidget {
  final Category? category;

  const CategoryScreen({super.key, this.category});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  late Future<List<Category>> categories;

  Future<List<Category>> fetchData() async {
    try {
      UpdateManager um = UpdateManager();
      um.showUpdateDialog(context);
      final CategoryService service = CategoryService();
      final data = await service.fetchCategories();
      return data;
    } catch (error) {
      rethrow;
    }
  }

  @override
  void initState() {
    super.initState();
    categories = fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const MainAppBar(
          hasBackButton: false,
          hasCartIcon: false,
        ),
        body: FutureBuilder<List<Category>>(
          future: categories,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Loading();
            }
            if (snapshot.hasError) {
              return Center(
                  child: ErrorCard(
                errorType: snapshot.error.toString(),
                refresh: () {
                  setState(() {
                    categories = fetchData();
                  });
                },
              ));
            }
            return buildCategoryScreen(snapshot.data!);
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

    ThemeData theme = Theme.of(context);
    return Row(
      children: [
        Container(
          width: 120,
          height: double.infinity,
          decoration: BoxDecoration(color: theme.cardColor),
          child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: categories.length,
              itemExtent: ScreenUtils.isTablet(context) ? 210 : 175,
              itemBuilder: (BuildContext context, i) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CategorySideBarCard(
                      category: categories[i],
                      isSelected: i == selectedIndex,
                      onTap: () {
                        setState(() {
                          selectedIndex = i;
                        });
                      },
                    ),
                  ],
                );
              }),
        ),
        Expanded(
          child: GridView.builder(
              itemCount: categories[selectedIndex].subcategories.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                childAspectRatio: childAspectRatio,
                mainAxisSpacing: ScreenUtils.isTablet(context) ? 3 : 0,
              ),
              itemBuilder: (context, j) {
                return SubcategoryCircularCard(
                    subcategory: categories[selectedIndex].subcategories[j]);
              }),
        )
      ],
    );
  }
}
