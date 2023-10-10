import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/screens/category/subcategory_screen.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class SubcategoryCircularCard extends StatelessWidget {
  final Subcategory subcategory;

  const SubcategoryCircularCard({
    super.key,
    required this.subcategory,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SubcategoryScreen(subcategory: subcategory),
            ));
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: theme.cardColor,
            child: ClipOval(
              child: CachedImage(
                url: subcategory.image,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subcategory.name,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: ScreenUtils.isTablet(context) ? 15 : 14,
                color: theme.colorScheme.secondaryContainer),
          )
        ],
      ),
    );
  }
}
