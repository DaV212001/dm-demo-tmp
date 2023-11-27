import 'package:e_commerce/components/main_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../components/category/subcategory_circular_card.dart';
import '../../../components/error_card.dart';
import '../../../components/item_card.dart';
import '../../../components/loading.dart';
import '../../../models/category.dart';
import '../../../models/subcategory.dart';
import '../../../services/category_service.dart';
import '../../../utils/screen_utils.dart';

class AllProducts extends StatefulWidget {
  final int categoryId;
  const AllProducts({super.key, required this.categoryId});

  @override
  State<AllProducts> createState() => _AllProductsState();
}

class _AllProductsState extends State<AllProducts> {
  Future? _future;

  @override
  void initState() {
    super.initState();
    _future = fetchData();
  }

  Future<dynamic> fetchData() async {
    try {
      final categoryService = CategoryService();
      final categoryData = await categoryService.fetchItemByCategoryId(widget.categoryId);
      return categoryData;
    } catch (error) {
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const MainAppBar(
          hasBackButton: true,
          hasCartIcon: false,

        ),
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
              return buildAllProducts(snapshot.data as Category);
            }));
  }
  Widget buildAllProducts(Category category){
    final bool isTablet = ScreenUtils.isTablet(context);
    final double desiredItemWidth = isTablet ? 165.w : 200.w;
    final double desiredItemHeight = isTablet ? 230.h : 260.h;
    final double childAspectRatio = desiredItemHeight / desiredItemWidth;
    return Padding(
      padding: const EdgeInsets.only(top: 10, left: 12,right: 12),
      child: Scaffold(
          body: Visibility(
            visible: category.items?.length == 0,
            child: Center(
                child: ErrorCard(
                    errorType: "empty_list")
            ),
            replacement: GridView.builder(
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio:  0.8,// increasing will make it thinner while decreasing will make it wider
                    crossAxisCount: 2,
                    mainAxisSpacing: isTablet ? 15.h : 10.h,
                    crossAxisSpacing: isTablet ? 15.w : 10.w
                ),
                itemCount: category.items?.length,
                itemBuilder: (context, index) {
                  return ItemCard(item: category.items![index],);
                }),
          )
      ),
    );
  }
}
