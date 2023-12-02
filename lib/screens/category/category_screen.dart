import 'dart:async';

import 'package:e_commerce/components/category/category_side_bar_card.dart';
import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/item_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/services/category_service.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:e_commerce/utils/update_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../components/pull_to_refresh.dart';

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

  Future? _future;

  Future<dynamic> fetchDataCat(int id) async {
    try {
      final categoryService = CategoryService();
      final categoryData = await categoryService.fetchItemByCategoryId(id);
      return categoryData;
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

  Widget buildCategoryScreen(List<Category> category) {
    final bool isTablet = ScreenUtils.isTablet(context);

    ThemeData theme = Theme.of(context);
    return Row(
      children: [
        Container(
          width: 100.w,
          height: double.infinity,
          decoration: BoxDecoration(color: theme.cardColor),
          child: RefreshWidget(
            child: ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: category.length,
                itemExtent: isTablet ? 150.h : 140.h,
                itemBuilder: (BuildContext context, i) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CategorySideBarCard(
                        category: category[i],
                        isSelected: i == selectedIndex,
                        onTap: () {
                          setState(() {
                            selectedIndex = i;
                            _future = fetchDataCat(category[selectedIndex].id);
                          });
                        },
                      ),
                    ],
                  );
                }),
            onRefresh: () async {
              setState(() {
                categories = fetchData();
              });
            },
          ),
        ),
        Expanded(
          child: Visibility(
            visible: category[selectedIndex].subcategories.length == 0,
            child: Center(child: ErrorCard(errorType: "empty_list")),
            replacement: RefreshWidget(
              child: FutureBuilder(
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
                            _future = fetchDataCat(category[selectedIndex].id);
                          });
                        },
                      ));
                    }
                    return buildAllProducts(snapshot.data as Category);
                  }),
              onRefresh: () async {
                setState(() {
                  _future = fetchDataCat(category[selectedIndex].id);
                });
              },
            ),
          ),
        )
      ],
    );
  }

  Widget buildAllProducts(Category category) {
    return Padding(
      padding: EdgeInsets.only(top: 10.h, left: 40.w, right: 40.w),
      child: Scaffold(
          body: Visibility(
        visible: category.items?.length == 0,
        child: Center(child: ErrorCard(errorType: "empty_list")),
        replacement: ListView.builder(
            physics: BouncingScrollPhysics(),
            scrollDirection: Axis.vertical,
            shrinkWrap: true,
            itemExtent: 250.h,
            itemCount: category.items?.length,
            itemBuilder: (context, index) {
              return ItemCard(
                item: category.items![index],
              );
            }),
      )),
    );
  }
}
