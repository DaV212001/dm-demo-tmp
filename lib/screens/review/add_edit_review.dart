import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/custom_form_field.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddEditReview extends StatefulWidget {
  final int itemId;
  final User user;
  final Review? review;
  final Function() refresh;

  const AddEditReview(
      {super.key,
      required this.user,
      required this.itemId,
      this.review,
      required this.refresh});

  @override
  State<AddEditReview> createState() => _AddEditReviewState();
}

class _AddEditReviewState extends State<AddEditReview> {
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final bodyController = TextEditingController();
  int ratingController = 3;
  bool awaitResponse = false;

  @override
  void initState() {
    if (widget.review != null) {
      titleController.text = widget.review!.title;
      bodyController.text = widget.review!.body;
      ratingController = widget.review!.rating.round();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    ThemeData theme = Theme.of(context);
    return Scaffold(
        appBar: MainAppBar(
          title: "add_review".tr(),
          hasMainIcons: false,
        ),
        body: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                  left: isTablet ? 80.w : 40.w,
                  right: isTablet ? 80.w : 40.w,
                  top: isTablet ? 50.h : 10.h),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Text(
                          "rating_".tr(),
                          style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.primary),
                        ),
                        RatingBar.builder(
                          initialRating: widget.review != null
                              ? widget.review!.rating.round().toDouble()
                              : 3,
                          minRating: 1,
                          direction: Axis.horizontal,
                          itemCount: 5,
                          itemPadding: EdgeInsets.symmetric(horizontal: 4.w),
                          itemSize: 25.sp,
                          itemBuilder: (context, _) => Icon(
                            Icons.star,
                            color: theme.colorScheme.inversePrimary,
                          ),
                          onRatingUpdate: (rating) {
                            setState(() {
                              ratingController = rating.round();
                            });
                          },
                        ),
                        Text(
                          ratingController.toString(),
                          style: TextStyle(fontSize: 15.sp),
                        )
                      ],
                    ),
                    gap(context),
                    CustomFormField(
                      controller: titleController,
                      name: "title".tr(),
                    ),
                    gap(context),
                    CustomFormField(
                      maxLines: 10,
                      minLines: 3,
                      controller: bodyController,
                      name: "body".tr(),
                    ),
                    gap(context),
                    Button(
                        awaitResponse: awaitResponse,
                        press: addReview,
                        text: "add_review".tr()),
                  ],
                ),
              ),
            ),
          ),
        ));
  }

  void addReview() async {
    if (formKey.currentState!.validate()) {
      setState(() {
        awaitResponse = true;
      });
      final review = Review(
          id: -1,
          title: titleController.text,
          body: bodyController.text,
          user: widget.user,
          rating: ratingController,
          time: DateTime.now());
      ItemService service = ItemService();
      String msg = "add_review_successful".tr();
      try {
        bool addedReview = await service.addReview(review, widget.itemId);
        if (addedReview) {
          widget.refresh();
          Navigator.of(context).popUntil((route) {
            return route.settings.name == '/item_screen';
          });
        } else {
          throw Exception();
        }
      } catch (e) {
        print(e);
        msg = "add_review_failed".tr();
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg)),
      );
      setState(() {
        awaitResponse = false;
      });
    }
  }

  Widget gap(BuildContext context) {
    return SizedBox(
      height: 20.h,
    );
  }
}
