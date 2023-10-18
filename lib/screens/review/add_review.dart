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

class AddReview extends StatefulWidget {
  final int itemId;
  final User user;

  const AddReview({super.key, required this.user, required this.itemId});

  @override
  State<AddReview> createState() => _AddReviewState();
}

class _AddReviewState extends State<AddReview> {
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final bodyController = TextEditingController();
  int ratingController = 1;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Scaffold(
        appBar: MainAppBar(
          title: "add_review".tr(),
          hasMainIcons: false,
        ),
        body: SingleChildScrollView(
          child: SafeArea(
            child: Container(
              alignment: Alignment.center,
              margin: EdgeInsets.symmetric(
                  horizontal: ScreenUtils.isTablet(context)
                      ? ScreenUtils.width(context) / 4
                      : 0),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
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
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.primary),
                        ),
                        RatingBar.builder(
                          initialRating: 3,
                          minRating: 1,
                          direction: Axis.horizontal,
                          itemCount: 5,
                          itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                          itemSize: ScreenUtils.isTablet(context) ? 30 : 25.0,
                          itemBuilder: (context, _) => Icon(
                            Icons.star,
                            color: theme.colorScheme.inversePrimary,
                          ),
                          onRatingUpdate: (rating) {
                            print(rating);
                            setState(() {
                              ratingController = rating.round();
                            });
                          },
                        ),
                        Text(ratingController.toString())
                      ],
                    ),
                    gap(context),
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
                        press: () async {
                          if (formKey.currentState!.validate()) {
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
                              await service.addReview(review, widget.itemId);
                              Navigator.pop(context);
                            } catch(e){
                              msg = "add_review_failed".tr();
                            }
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text(msg)),
                            );
                          }
                        },
                        text: "add_review".tr()),
                  ],
                ),
              ),
            ),
          ),
        ));
  }

  Widget gap(BuildContext context) {
    return SizedBox(
      height: ScreenUtils.isTablet(context) ? 20 : 10,
    );
  }
}
