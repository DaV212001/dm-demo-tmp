import 'package:e_commerce/models/subcategory.dart';
import 'package:e_commerce/screens/category/subcategory_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class SubcategoryCard extends StatelessWidget {
  final Subcategory subcategory;
  const SubcategoryCard({super.key, required this.subcategory});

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
      child: Container(
        padding:  EdgeInsets.symmetric(vertical: 5, horizontal: ScreenUtils.isTablet(context) ? 15 : 7),
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          color: AppColors.primary,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(
              height: ScreenUtils.isTablet(context) ? 120 : 100,
              // decoration: const BoxDecoration(
              //   borderRadius: BorderRadius.all(Radius.circular(10)),
              //   color: AppColors.card,
              // ),
              child: Image.asset( //Later use network url
                subcategory.imageUrl,
                fit: BoxFit.contain,
              ),
            ),
            Text(
              subcategory.name.replaceAll("-", " "),
              textAlign: TextAlign.start,
              style:  TextStyle(
                fontSize: ScreenUtils.isTablet(context) ? 20 : 12,
                color: Colors.white,
                fontWeight: FontWeight.w500
              ),
            ),
          ],
        ),
      ),
    );
  }
}
