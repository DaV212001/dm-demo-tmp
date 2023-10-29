import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/components/star_rating.dart';
import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/screens/item/item_screen.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

class ItemCard extends StatefulWidget {
  final Item item;

  const ItemCard({
    super.key,
    required this.item,
  });

  @override
  State<ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final ThemeData theme = Theme.of(context);
    return Ink(
      child: InkWell(
        onTap: () {
          pushNewScreenWithRouteSettings(
            context,
            screen: ItemScreen(item: widget.item),
            withNavBar: false,
            settings: RouteSettings(name: '/item_screen'),
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        },
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 5.h, horizontal: 5.w),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: AppTheme.allBorderRadius,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                  width: double.infinity,
                  height: isTablet ? 105.h : 110.h,
                  child: ClipRRect(
                    borderRadius: AppTheme.topBorderRadius,
                    child: CachedImage(
                      url: widget.item.thumbnailUrl,
                      fit: BoxFit.fill,
                    ),
                  )),
              buildDetails(context, theme)
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDetails(BuildContext context, ThemeData theme) {
    final bool isTablet = ScreenUtils.isTablet(context);
    bool discounted = widget.item.discountPrice < widget.item.price;
    return Expanded(
      child: Container(
        padding: EdgeInsets.only(bottom: 5.h, left: 5.w, right: 5.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              "Min Order " + widget.item.minimumOrder.toString(),
              textAlign: TextAlign.start,
              style: TextStyle(
                  fontSize: isTablet ? 8.sp : 12.sp,
                  fontWeight: FontWeight.w400,
                  color: theme.colorScheme.secondaryContainer),
            ),
            Text(
              widget.item.name,
              textAlign: TextAlign.start,
              style: TextStyle(
                  fontSize: isTablet ? 10.sp : 14.sp,
                  fontWeight: FontWeight.w500,
                  color: theme.colorScheme.tertiary),
            ),
            StarRating(rating: widget.item.rating),
            Row(
              children: [
                if (discounted)
                  Text(
                    "etb".tr(
                        args: [widget.item.discountPrice.toString()]),
                    style: TextStyle(
                        fontSize: isTablet ? 9.sp :13.sp,
                        fontWeight: FontWeight.w400,
                        color: theme.buttonTheme.colorScheme?.primary),
                  ),
                if (discounted)
                  SizedBox(
                    width: 10.w,
                  ),
                Text(
                  "etb".tr(args: [widget.item.price.toString()]),
                  style: TextStyle(
                      fontSize: isTablet ? 9.sp : 13.sp,
                      fontWeight: FontWeight.w400,
                      decoration:
                          discounted ? TextDecoration.lineThrough : null,
                      color: discounted
                          ? theme.colorScheme.secondaryContainer
                          : theme.buttonTheme.colorScheme?.primary),
                ),
              ],
            ),
            SizedBox(
              width: double.infinity,
              height: isTablet ? 26.h : 30.h,
              child: ElevatedButton(
                onPressed: () {
                  Cart.addItem(widget.item);
                  setState(() {
                    Cart.updateItemCount();
                  });
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: theme.buttonTheme.colorScheme?.primary),
                child: FittedBox(
                  child: Text(
                    'add_to_cart'.tr(),
                    style: TextStyle(
                        fontSize: isTablet ? 12.sp : 16.sp,
                        fontWeight: FontWeight.w500,
                        color: theme.buttonTheme.colorScheme?.secondary),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
