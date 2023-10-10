import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class StarRating extends StatelessWidget {
  final double rating;

  const StarRating({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final roundedRating = rating.round();
    return Row(
      children: List.generate(5, (index) {
        return Container(
          margin: const EdgeInsets.only(right: 2),
          child: Icon(
            Icons.star,
            color: index < roundedRating
                ? theme.colorScheme.inversePrimary
                : theme.unselectedWidgetColor,
            size: ScreenUtils.isTablet(context) ? 20 : 15.0,
          ),
        );
      }),
    );
  }
}
