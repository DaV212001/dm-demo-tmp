import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/order/order_card.dart';
import 'package:e_commerce/components/pull_to_refresh.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../models/my_orders.dart';

class VerticalOrdersList extends StatelessWidget {
  final PagingController<int, MyOrders> pagingController;

  const VerticalOrdersList({super.key, required this.pagingController});

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final double desiredItemWidth = isTablet ? 200.w : 250.w;
    final double desiredItemHeight = isTablet ? 150.h : 120.h;
    final double screenWidth = ScreenUtils.width(context);

    final int crossAxisCount = (screenWidth / desiredItemWidth).floor();
    final double childAspectRatio = desiredItemWidth / desiredItemHeight;

    return RefreshWidget(
      onRefresh: () async {
        pagingController.refresh();
      },
      child: PagedGridView<int, MyOrders>(
        pagingController: pagingController,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          childAspectRatio: childAspectRatio,
          mainAxisSpacing: ScreenUtils.isTablet(context) ? 5 : 0,
        ),
        builderDelegate: PagedChildBuilderDelegate<MyOrders>(
          firstPageProgressIndicatorBuilder: (context) => Loading(),
          newPageProgressIndicatorBuilder: (_) => Loading(),
          noMoreItemsIndicatorBuilder: (context) {
            return SizedBox.shrink();
          },
          noItemsFoundIndicatorBuilder: (_) =>
              ErrorCard(errorType: "empty_order_list"),
          firstPageErrorIndicatorBuilder: (_) => ErrorCard(
            refresh: () => pagingController.refresh(),
            errorType: pagingController.error.toString(),
          ),
          // newPageErrorIndicatorBuilder: (_) => NewPageErrorIndicator(
          //   error: _pagingController.error,
          //   onTryAgain: () => _pagingController.retryLastFailedRequest(),
          // ),
          itemBuilder: (context, order, index) {
            print("itemBuilder = $order");
            print("itemBuilder = ${order.product.name}");
            print("itemBuilder = ${order.quantity}");
            print("itemBuilder = ${order.price}");
            return OrderCard(order: order);
          },
        ),
      ),
    );
  }
}
