import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/vertical_items_list.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/services/category_service.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class CategoryFullScreen extends StatefulWidget {
  final int categoryId;

  const CategoryFullScreen({super.key, required this.categoryId});

  @override
  State<CategoryFullScreen> createState() => _CategoryFullScreenState();
}

class _CategoryFullScreenState extends State<CategoryFullScreen> {
  late Future<List<Item>> items;
  final PagingController<int, Item> _pagingController =
      PagingController(firstPageKey: 1);
  int selectedIndex = 0;

  Future<dynamic> fetchData(int id, int pageKey) async {
    try {
      final categoryService = CategoryService();
      final categoryData =
          await categoryService.fetchItemByCategoryId(id, pageKey);
      return categoryData;
    } catch (error) {
      rethrow;
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      fetchData(widget.categoryId, pageKey).then((data) {
        if (data.length < 10) {
          _pagingController.appendLastPage(data);
        } else {
          _pagingController.appendPage(data, pageKey + 1);
        }
      }).catchError((error) {
        _pagingController.error = error;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBar(
          // title: widget.subcategory.name,
          hasSearchField: true),
      body:
          Center(child: VerticalItemsList(pagingController: _pagingController)),
    );
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }
}
