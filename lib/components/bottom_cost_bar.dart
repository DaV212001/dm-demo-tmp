import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class BottomCostBar extends StatelessWidget {
  final ValueChanged<Null>? refresh;
  final String buttonLabel;
  final String cost;
  final String deliveryText;
  final Function() onClick;
  final bool showErrorText;
  final String? errorText;

  const BottomCostBar(
      {super.key,
      this.refresh,
      required this.buttonLabel,
      required this.cost,
      required this.deliveryText,
      required this.onClick,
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

    ThemeData theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'total'.tr(),
                  style: TextStyle(
                      fontSize: ScreenUtils.isTablet(context) ? 20 : 18,
                      color: theme.unselectedWidgetColor,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  cost,
                  style: TextStyle(
                      color: theme.colorScheme.tertiary,
                      fontSize: ScreenUtils.isTablet(context) ? 20 : 18,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Text(
              deliveryText,
              style: TextStyle(
                  fontSize: ScreenUtils.isTablet(context) ? 20 : 14,
                  color: theme.colorScheme.secondaryContainer,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
              backgroundColor: theme.buttonTheme.colorScheme?.primary,
              fixedSize: Size(ScreenUtils.isTablet(context) ? 200 : 130,
                  ScreenUtils.isTablet(context) ? 50 : 35)),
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
