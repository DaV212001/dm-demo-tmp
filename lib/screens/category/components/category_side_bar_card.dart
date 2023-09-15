
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CategorySideBarCard extends StatelessWidget {
  final String imageTitle;
  final String title;
  final VoidCallback onTap;

  const CategorySideBarCard({super.key,required this.title,required this.imageTitle,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          splashColor: AppColors.grey,
          child: Column(
            children:[
              Expanded(child: Image.asset(imageTitle)),
              Text(
                title,
                textAlign: TextAlign.center,
            ),

            ]
          ),
        ),
      ),
    );
  }
}