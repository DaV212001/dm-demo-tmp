import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/item_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/pull_to_refresh.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class VerticalItemsList extends StatelessWidget {
  final PagingController<int, Item> pagingController;
  final bool isSearchList;
  const VerticalItemsList(
      {super.key, required this.pagingController, this.isSearchList = false});

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final double desiredItemWidth = isTablet ? 130.w : 150.w;
    final double desiredItemHeight = isTablet ? 230.h : 190.h;
    final double screenWidth = ScreenUtils.width(context);

    final int crossAxisCount = (screenWidth / desiredItemWidth).floor();
    final double childAspectRatio = desiredItemWidth / desiredItemHeight;

    return RefreshWidget(
      child: PagedGridView<int, Item>(
          shrinkWrap: true,
          pagingController: pagingController,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: childAspectRatio,
            mainAxisSpacing: isTablet ? 5 : 0,
          ),
          builderDelegate: PagedChildBuilderDelegate<Item>(
            firstPageProgressIndicatorBuilder: (_) => Loading(),
            newPageProgressIndicatorBuilder: (_) => Loading(),
            noMoreItemsIndicatorBuilder: (_) => SizedBox.shrink(),
            noItemsFoundIndicatorBuilder: (_) => ErrorCard(
                errorType: isSearchList ? "empty_search_list" : "empty_list"),
            firstPageErrorIndicatorBuilder: (_) => ErrorCard(
                refresh: () => pagingController.refresh(),
                errorType: isSearchList ? "empty_search_list" : "empty_list"),
            // newPageErrorIndicatorBuilder: (_) => NewPageErrorIndicator(
            //   error: _pagingController.error,
            //   onTryAgain: () => _pagingController.retryLastFailedRequest(),
            // ),
            itemBuilder: (context, item, index) {
              return ItemCard(item: item);
            },
          ),
        ),
      onRefresh: ()async{
        pagingController.refresh();
      },
    );
  }
}
