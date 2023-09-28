import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/screens/category/subcategory_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class SubcategoryCircularCard extends StatelessWidget {
  final Subcategory subcategory;

  const SubcategoryCircularCard({super.key, required this.subcategory});

  @override
  Widget build(BuildContext context) {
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
              radius: ScreenUtils.isTablet(context) ? 45 : 30,
              backgroundColor: AppColors.card,
              child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: CachedImage(
                    url: subcategory.imageUrl,
                    fit: BoxFit.contain,
                  ))),
          const SizedBox(height: 5),
          Text(
            subcategory.name.replaceAll("-", " "),
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: ScreenUtils.isTablet(context) ? 15 : 11,
                color: AppColors.grey),
          )
        ],
      ),
    );
  }
}
