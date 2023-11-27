import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/pull_to_refresh.dart';
import 'package:e_commerce/components/vertical_items_list.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SubcategoryScreen extends StatefulWidget {
  final Subcategory subcategory;

  const SubcategoryScreen({super.key, required this.subcategory});

  @override
  State<SubcategoryScreen> createState() => _SubcategoryScreenState();
}

class _SubcategoryScreenState extends State<SubcategoryScreen> {
  late Future<List<Item>> items;
  final PagingController<int, Item> _pagingController =
      PagingController(firstPageKey: 1);

  Future<List<Item>> fetchData(int id, int pageKey) async {
    try {
      final service = ItemService();
      final data = await service.fetchItemsForSubcategory(id, pageKey);
      return data;
    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      fetchData(widget.subcategory.id, pageKey).then((data) {
        if (data.length < 15) {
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
            hasSearchField: true
        ),
        body:  VerticalItemsList(
            pagingController: _pagingController
        ),
    );
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }
}
