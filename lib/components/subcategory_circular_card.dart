import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/screens/subcategory_screen.dart';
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
              builder: (context) =>
                  SubcategoryScreen(subcategory: subcategory),
            ));
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: ScreenUtils.isTablet(context) ? 75 : 55,
            height: ScreenUtils.isTablet(context) ? 75 : 55,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.card,
            ),
            child: Image.asset(subcategory.imageUrl),//LATER: THIS WILL BE CHANGED TO A NETWORK Image
          ),
          const SizedBox(height: 5),
          Text(
            subcategory.name.replaceAll("-", " "),
            textAlign: TextAlign.center,
            style:  TextStyle(
              fontSize: ScreenUtils.isTablet(context) ? 15 : 11,
              color: AppColors.grey
            ),
          )
        ],
      ),
    );
  }
}
