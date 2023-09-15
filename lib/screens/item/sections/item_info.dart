import 'package:e_commerce/components/star_rating.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class ItemInfo extends StatelessWidget {
  final String title;
  final String description;
  final double rating;
  final int noOfRating;

  const ItemInfo(
      {super.key,
      required this.title,
      required this.description,
      required this.rating,
      required this.noOfRating});

  @override
  Widget build(BuildContext context) {
    return Container(
      height:  ScreenUtils.isTablet(context) ? 125 :100,
      margin: const EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.symmetric(
          horizontal: ScreenUtils.isTablet(context) ? 20 : 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: ScreenUtils.isTablet(context) ? 23 : 17),
          ),
          Text(
            description,
            style: TextStyle(
                fontSize: ScreenUtils.isTablet(context) ? 21 : 15),
          ),
          Row(
            children: [
              StarRating(rating: rating),
              const SizedBox(width: 10,),
              Text(
                noOfRating.toString(),
                style: TextStyle(
                    color: AppColors.grey,
                    fontSize: ScreenUtils.isTablet(context) ? 21 : 15),
              ),
            ],
          )
        ],
      ),
    );
  }
}
