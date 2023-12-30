import 'package:e_commerce/components/category/category_side_bar_card.dart';
import 'package:e_commerce/components/vertical_items_list.dart';
import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/services/category_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class CategoryTab extends StatefulWidget {
  final List<Category> categories;

  const CategoryTab({super.key, required this.categories});

  @override
  State<CategoryTab> createState() => _CategoryTabState();
}

class _CategoryTabState extends State<CategoryTab> {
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
      fetchData(widget.categories[selectedIndex].id, pageKey).then((data) {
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
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Container(
          width: double.infinity,
          height: 110.h,
          child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.categories.length,
              itemExtent: 150.h,
              itemBuilder: (BuildContext context, i) {
                return CategorySideBarCard(
                  category: widget.categories[i],
                  isSelected: i == selectedIndex,
                  onTap: () {
                    setState(() {
                      selectedIndex = i;
                    });
                    Future.delayed(Duration(seconds: 0));
                    _pagingController.refresh();
                  },
                );
              }),
        ),
        Expanded(child: VerticalItemsList(pagingController: _pagingController))
      ],
    );
  }
}
