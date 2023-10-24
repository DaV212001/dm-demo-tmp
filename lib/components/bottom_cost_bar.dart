import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class BottomCostBar extends StatelessWidget {
  final ValueChanged<Null>? refresh;
  final String buttonLabel;
  final double price;
  final String deliveryText;
  final Function() onClick;
  final bool showErrorText;
  final double? discountPrice;
  final String? errorText;

  const BottomCostBar(
      {super.key,
      this.refresh,
      required this.buttonLabel,
      required this.price,
      required this.deliveryText,
      required this.onClick,
      this.discountPrice,
      this.showErrorText = false,
      this.errorText});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return BottomAppBar(
      child: Container(
        decoration: BoxDecoration(
          color: theme.buttonTheme.colorScheme?.primaryContainer,
        ),
        height: 80,
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            child: buildBottomAppBarContent(context)),
      ),
    );
  }

  Widget buildBottomAppBarContent(BuildContext context) {
    if (showErrorText && errorText != null) {
      return Center(
        child: Text(
          errorText!,
          textAlign: TextAlign.center,
        ),
      );
    }
    bool discounted = discountPrice != null ? discountPrice! < price : false;
    // discounted = false;

    ThemeData theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (discounted)
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Price: ',
                  style: TextStyle(
                      fontSize: ScreenUtils.isTablet(context) ? 20 : 18,
                      color: theme.colorScheme.tertiary,
                      fontWeight: FontWeight.w500),
                ),
                  Text(
                "etb".tr(args: [discountPrice.toString()]),
                    style: TextStyle(
                        color: theme.colorScheme.tertiary,
                        fontSize: ScreenUtils.isTablet(context) ? 20 : 18,
                        fontWeight: FontWeight.w500),
                  ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Original Price: ',
                  style: TextStyle(
                      decoration:
                      discounted ? TextDecoration.lineThrough : null,
                      color: discounted
                          ? theme.colorScheme.secondaryContainer
                          : theme.colorScheme.tertiary,
                      fontSize: discounted
                          ? ScreenUtils.isTablet(context) ? 20 : 15
                          : ScreenUtils.isTablet(context) ? 20 : 18,
                      fontWeight: FontWeight.w500),
                ),
                Text(
                  "etb".tr(args: [price.toString()]),
                  style: TextStyle(
                      decoration:
                      discounted ? TextDecoration.lineThrough : null,
                      color: discounted
                          ? theme.colorScheme.secondaryContainer
                          : theme.colorScheme.tertiary,
                      fontSize:  discounted
                          ? ScreenUtils.isTablet(context) ? 20 : 15
                          : ScreenUtils.isTablet(context) ? 20 : 16,
                      fontWeight: FontWeight.w500),
                ),
              ],
            ),
            // Text(
            //   deliveryText,
            //   style: TextStyle(
            //       fontSize: ScreenUtils.isTablet(context) ? 20 : 14,
            //       color: theme.colorScheme.secondaryContainer,
            //       fontWeight: FontWeight.w500),
            // ),
          ],
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.buttonTheme.colorScheme?.primary,
            // fixedSize: Size(ScreenUtils.isTablet(context) ? 200 : 130,
            //     ScreenUtils.isTablet(context) ? 50 : 35)
          ),
          onPressed: onClick,
          child: Text(
            buttonLabel,
            style: TextStyle(
              color: theme.buttonTheme.colorScheme?.secondary,
              fontSize: ScreenUtils.isTablet(context) ? 22 : 18,
            ),
          ),
        ),
      ],
    );
  }
}
