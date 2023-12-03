import 'dart:async';

import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/screens/category/sections/category_tab.dart';
import 'package:e_commerce/services/category_service.dart';
import 'package:e_commerce/utils/update_manager.dart';
import 'package:flutter/material.dart';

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
            return RefreshWidget(
                onRefresh: () async {
                  setState(() {
                    categories = fetchData();
                  });
                },
                child: CategoryTab(categories: snapshot.data!));
          },
        ));
  }
}
