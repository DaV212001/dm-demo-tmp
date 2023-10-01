import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/item_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class VerticalItemsList extends StatelessWidget {
  final PagingController<int, Item> pagingController;
  const VerticalItemsList({super.key, required this.pagingController});

  @override
  Widget build(BuildContext context) {
    final double desiredItemWidth = ScreenUtils.isTablet(context) ? 250 : 150;
    final double desiredItemHeight = ScreenUtils.isTablet(context) ? 300 : 200;
    final double screenWidth = ScreenUtils.width(context);

    final int crossAxisCount = (screenWidth / desiredItemWidth).floor();
    final double childAspectRatio = desiredItemWidth / desiredItemHeight;

    //Later add all the Error cards
    return PagedGridView<int, Item>(
      pagingController: pagingController,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        mainAxisSpacing: ScreenUtils.isTablet(context) ? 5 : 0,
      ),
      builderDelegate: PagedChildBuilderDelegate<Item>(
        firstPageProgressIndicatorBuilder: (_) => Loading(),
        newPageProgressIndicatorBuilder: (_) => Loading(),
        noMoreItemsIndicatorBuilder: (_) => SizedBox.shrink(),
        // noItemsFoundIndicatorBuilder: (_) => NoItemsFoundIndicator(),
        firstPageErrorIndicatorBuilder: (_) => ErrorCard(
          refresh: () => pagingController.refresh(),
          errorType: pagingController.error.toString(),
        ),
        // newPageErrorIndicatorBuilder: (_) => NewPageErrorIndicator(
        //   error: _pagingController.error,
        //   onTryAgain: () => _pagingController.retryLastFailedRequest(),
        // ),
        itemBuilder: (context, item, index) {
          return ItemCard(item: item);
        },
      ),
    );
  }
}
