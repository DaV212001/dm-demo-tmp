import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final String title;
  final bool showMore;
  final Function()? smLink;
  final String? showMoreText;

  const Header(
      {super.key,
      required this.title,
      this.showMore = false,
      this.smLink,
      this.showMoreText});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(top: 15, bottom: 10),
      padding: EdgeInsets.symmetric(
          horizontal: ScreenUtils.isTablet(context) ? 20 : 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
                letterSpacing: 0.75,
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.tertiary),
          ),
          Visibility(
              visible: showMore,
              child: TextButton(
                onPressed: smLink,
                child: Text(showMoreText ?? "",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: theme.colorScheme.primary)),
              )),
        ],
      ),
    );
  }
}
