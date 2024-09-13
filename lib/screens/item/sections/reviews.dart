import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/components/item/review_card.dart';
import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/auth/login_screen.dart';
import 'package:e_commerce/screens/review/add_edit_review.dart';
import 'package:e_commerce/services/authorization_service.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar/persistent_tab_view.dart';

class Reviews extends StatefulWidget {
  final int itemId;
  final List<Review> reviews;
  final Function() refresh;

  const Reviews(
      {super.key,
      required this.reviews,
      required this.itemId,
      required this.refresh});

  @override
  State<Reviews> createState() => _ReviewsState();
}

class _ReviewsState extends State<Reviews> {
  bool awaitResponse = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Header(
          title: "reviews".tr(),
          showMore: true,
          showMoreText: "add_review".tr(),
          awaitResponse: awaitResponse,
          smLink: () async {
            if (await AuthService.isUserLoggedIn()) {
              setState(() {
                awaitResponse = true;
              });
              UserService service = UserService();
              User user = await service.fetchLoggedInUser();
              Review? userReview;
              for (Review review in widget.reviews) {
                if (review.user.id == user.id) {
                  userReview = review;
                  break;
                }
              }
              setState(() {
                awaitResponse = false;
              });
              PersistentNavBarNavigator.pushNewScreenWithRouteSettings(
                context,
                screen: AddEditReview(
                    itemId: widget.itemId,
                    user: user,
                    review: userReview,
                    refresh: widget.refresh),
                withNavBar: false,
                settings: RouteSettings(name: '/add_review'),
                pageTransitionAnimation: PageTransitionAnimation.cupertino,
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("login_before_adding_review".tr()),
                ),
              );
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginScreen(),
                ),
              );
            }
          },
        ),
        if (widget.reviews.length == 0) ...noReviews(),
        if (widget.reviews.length != 0)
          ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.reviews.length,
              itemBuilder: (BuildContext context, int index) {
                return ReviewCard(review: widget.reviews[index]);
              })
      ],
    );
  }

  List<Widget> noReviews() {
    return [
      Center(
        child: Text(
          "empty_reviews_title".tr(),
          style: TextStyle(fontSize: 15.sp),
        ),
      ),
      SizedBox(height: 5.h),
      Center(
        child: Text(
          "empty_reviews_body".tr(),
          style: TextStyle(fontSize: 12.sp),
        ),
      ),
    ];
  }
}
