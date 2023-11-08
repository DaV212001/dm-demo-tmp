import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/utils/filled_data.dart';

class Review {
  int? productId;
  int id;
  String title;
  User user;
  int rating;
  DateTime time;
  String body;

  Review(
      {required this.id,
      required this.title,
      required this.user,
      required this.rating,
      required this.time,
      required this.body});

  factory Review.fromJson(Map<String, dynamic> json) {
    print("hereeeeeeeeeeeeeeeee at review");
    return Review(
      id: json["id"],
      title: json['title'],
      user: User.fromReviewJson(json['user']),
      rating: int.parse(json['rating']),
      time: DateTime.parse(json['created_at'] ?? FilledData.date),
      body: json['body'] ?? FilledData.reviewBody,
    );
  }
}
