import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/components/star_rating.dart';
import 'package:e_commerce/generated/assets.dart';
import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class ReviewCard extends StatelessWidget {
  final Review review;

  const ReviewCard({super.key, required this.review});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.symmetric(
          vertical: 5, horizontal: ScreenUtils.isTablet(context) ? 20 : 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            review.title,
            style: TextStyle(
                fontSize: ScreenUtils.isTablet(context) ? 20 : 17,
                fontWeight: FontWeight.w500),
          ),
          const SizedBox(
            height: 7,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: theme.cardColor,
                radius: ScreenUtils.isTablet(context) ? 25 : 18,
                child: ClipOval(
                  child: review.user.profilePicture != null
                      ? CachedImage(
                          url: review.user.profilePicture!,
                          fit: BoxFit.cover,
                        )
                      : SvgPicture.asset(
                         Assets.imagesPerson,
                        ),
                ),
              ),
              const SizedBox(
                width: 5,
              ),
              Text(
                "${review.user.firstName} ${review.user.lastName}",
                style: TextStyle(
                    color: theme.colorScheme.secondaryContainer,
                    fontSize: ScreenUtils.isTablet(context) ? 18 : 15),
              ),
              const SizedBox(
                width: 10,
              ),
              Text(
                review.rating.toString(),
                style: TextStyle(
                    fontSize: ScreenUtils.isTablet(context) ? 18 : 15),
              ),
              StarRating(rating: review.rating.toDouble()),
            ],
          ),
          const SizedBox(
            height: 7,
          ),
          Text(
            DateFormat('yyyy-MM-dd HH:mm').format(review.time),
            style: TextStyle(
                color: theme.colorScheme.secondaryContainer,
                fontSize: ScreenUtils.isTablet(context) ? 16 : 13),
          ),
          const SizedBox(
            height: 7,
          ),
          Text(
            review.body,
            style: TextStyle(fontSize: ScreenUtils.isTablet(context) ? 18 : 15),
          )
        ],
      ),
    );
  }
}
