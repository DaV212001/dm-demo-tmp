import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/components/star_rating.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/screens/item/item_screen.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

import 'error_card.dart';
import 'loading.dart';

class ItemCard2 extends StatefulWidget {
  final Future<Item> item;

  const ItemCard2({
    super.key,
    required this.item,
  });

  @override
  State<ItemCard2> createState() => _ItemCard2State();
}

class _ItemCard2State extends State<ItemCard2> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: widget.item,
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
                      // _future = fetchData();
                    });
                  },
                ));
          }
          return buildCard(snapshot.data as Item);
        });
  }
  Widget buildCard(Item item){
    final bool isTablet = ScreenUtils.isTablet(context);
    final ThemeData theme = Theme.of(context);
    return Container(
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
                  url: item.thumbnailUrl,
                  fit: BoxFit.fill,
                ),
              )),
          buildDetails(context, theme, item)
        ],
      ),
    );
  }
  Widget buildDetails(BuildContext context, ThemeData theme, Item item) {
    final bool isTablet = ScreenUtils.isTablet(context);
    bool discounted = item.discountPrice < item.price;
    return Expanded(
      child: Container(
        padding: EdgeInsets.only(bottom: 15.h, left: 5.w, right: 5.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              "Min Order " + item.minimumOrder.toString(),
              textAlign: TextAlign.start,
              style: TextStyle(
                  fontSize: isTablet ? 8.sp : 12.sp,
                  fontWeight: FontWeight.w400,
                  color: theme.colorScheme.secondaryContainer),
            ),
            Text(
              item.name,
              textAlign: TextAlign.start,
              style: TextStyle(
                  fontSize: isTablet ? 10.sp : 14.sp,
                  fontWeight: FontWeight.w500,
                  color: theme.colorScheme.tertiary),
            ),
            StarRating(rating: item.rating),
            Row(
              children: [
                if (discounted)
                  Text(
                    "etb".tr(args: [item.discountPrice.toString()]),
                    style: TextStyle(
                        fontSize: isTablet ? 9.sp : 13.sp,
                        fontWeight: FontWeight.w400,
                        color: theme.buttonTheme.colorScheme?.primary),
                  ),
                if (discounted)
                  SizedBox(
                    width: 10.w,
                  ),
                Text(
                  "etb".tr(args: [item.price.toString()]),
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
                onPressed: () async {
                  print("Clicked");
                  print(item);
                  print(item.name);
                  pushNewScreenWithRouteSettings(
                    context,
                    screen: ItemScreen(item: item),
                    withNavBar: false,
                    settings: RouteSettings(name: '/item_screen'),
                    pageTransitionAnimation: PageTransitionAnimation.cupertino,
                  );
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
