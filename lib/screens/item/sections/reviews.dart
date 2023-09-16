import 'package:e_commerce/screens/item/components/review_card.dart';
import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/components/header.dart';
import 'package:flutter/cupertino.dart';

class Reviews extends StatelessWidget {
  final List<Review> reviews;
  const Reviews({super.key, required this.reviews});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Header(title: "Reviews" ,showMore: false),
        ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: reviews.length,
            itemBuilder: (BuildContext context, int index) {
              return ReviewCard(review: reviews[index]);
            }
        )
      ],
    );
  }
}
