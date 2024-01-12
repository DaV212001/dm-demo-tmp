import 'package:e_commerce/components/category/subcategory_card.dart';
import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class VerticalSubCategoryList extends StatelessWidget {
  final List<Subcategory> subcategories;

  const VerticalSubCategoryList({super.key, required this.subcategories});

  @override
  Widget build(BuildContext context) {
    final PagingController<int, Subcategory> pagingController =
        PagingController(firstPageKey: 1);
    pagingController.appendLastPage(subcategories);

    final bool isTablet = ScreenUtils.isTablet(context);
    final double desiredItemWidth = isTablet ? 130.w : 150.w;
    final double desiredItemHeight = isTablet ? 150.h : 130.h;
    final double screenWidth = ScreenUtils.width(context);

    final int crossAxisCount = (screenWidth / desiredItemWidth).floor();
    final double childAspectRatio = desiredItemWidth / desiredItemHeight;

    return PagedGridView<int, Subcategory>(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      shrinkWrap: true,
      pagingController: pagingController,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        mainAxisSpacing: isTablet ? 5 : 0,
      ),
      builderDelegate: PagedChildBuilderDelegate<Subcategory>(
        firstPageProgressIndicatorBuilder: (_) => Loading(),
        newPageProgressIndicatorBuilder: (_) => Loading(),
        noMoreItemsIndicatorBuilder: (_) => SizedBox.shrink(),
        noItemsFoundIndicatorBuilder: (_) => ErrorCard(errorType: "empty_list"),
        firstPageErrorIndicatorBuilder: (_) => ErrorCard(
            refresh: () => pagingController.refresh(), errorType: "empty_list"),
        // newPageErrorIndicatorBuilder: (_) => NewPageErrorIndicator(
        //   error: _pagingController.error,
        //   onTryAgain: () => _pagingController.retryLastFailedRequest(),
        // ),
        itemBuilder: (context, item, index) {
          return SubcategoryCard(subCategory: item);
        },
      ),
    );
  }
}
