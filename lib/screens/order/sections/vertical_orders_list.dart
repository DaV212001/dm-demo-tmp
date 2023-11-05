import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/order/order_card.dart';
import 'package:e_commerce/models/order.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class VerticalOrdersList extends StatelessWidget {
  final PagingController<int, Order> pagingController;

  const VerticalOrdersList({super.key, required this.pagingController});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = ScreenUtils.width(context);
    final double desiredItemWidth =
        ScreenUtils.isTablet(context) ? 380 : screenWidth - 20;
    final double desiredItemHeight = ScreenUtils.isTablet(context) ? 140 : 150;
    final int crossAxisCount = (screenWidth / desiredItemWidth).floor();
    final double childAspectRatio = desiredItemWidth / desiredItemHeight;

    return PagedGridView<int, Order>(
      pagingController: pagingController,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        mainAxisSpacing: ScreenUtils.isTablet(context) ? 5 : 0,
      ),
      builderDelegate: PagedChildBuilderDelegate<Order>(
        firstPageProgressIndicatorBuilder: (_) => Loading(),
        newPageProgressIndicatorBuilder: (_) => Loading(),
        noMoreItemsIndicatorBuilder: (_) => SizedBox.shrink(),
        noItemsFoundIndicatorBuilder: (_) => ErrorCard(errorType: "empty_order_list"),
        firstPageErrorIndicatorBuilder: (_) => ErrorCard(
          refresh: () => pagingController.refresh(),
          errorType: pagingController.error.toString(),
        ),
        // newPageErrorIndicatorBuilder: (_) => NewPageErrorIndicator(
        //   error: _pagingController.error,
        //   onTryAgain: () => _pagingController.retryLastFailedRequest(),
        // ),
        itemBuilder: (context, order, index) {
          return OrderCard(order: order);
        },
      ),
    );
  }
}
