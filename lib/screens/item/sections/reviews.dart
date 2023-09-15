import 'package:e_commerce/screens/item/components/review_card.dart';
import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/services/review_service.dart';
import 'package:flutter/cupertino.dart';

class Reviews extends StatefulWidget {
  const Reviews({super.key});

  @override
  State<Reviews> createState() => _ReviewsState();
}

class _ReviewsState extends State<Reviews> {
  List<Review> reviews = [];
  @override
  void initState() {
    super.initState();
    _fetchDataAndMapToReviews();
  }

  Future<void> _fetchDataAndMapToReviews() async {
    try {
      final ReviewService service = ReviewService();
      final data = await service.fetchReviews();
      setState(() {
        reviews = data;
      });
    } catch (error) {
      print('Error: $error');
    }
  }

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
