import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/screens/category/sections/vertical_sub_category_list.dart';
import 'package:flutter/material.dart';

class CategorySubcategoryScreen extends StatefulWidget {
  final Category category;

  const CategorySubcategoryScreen({super.key, required this.category});

  @override
  State<CategorySubcategoryScreen> createState() =>
      _CategorySubcategoryScreenState();
}

class _CategorySubcategoryScreenState extends State<CategorySubcategoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBar(
        title: widget.category.name,
        hasSearchField: false,
      ),
      body:
          VerticalSubCategoryList(subcategories: widget.category.subcategories),
    );
  }
}
