import 'package:e_commerce/models/user.dart';

class Review {
  String title;
  User user;
  int rating;
  DateTime time;
  String body;

  Review(
      {required this.title,
      required this.user,
      required this.rating,
      required this.time,
      required this.body});

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      title: json['title'],
      user: User.fromReviewJson(json['user']),
      rating: json['rating'],
      time: DateTime.parse(json['created_at'] ?? "2023-09-29T16:53:08.000000Z"),
      body: json['body'],
    );
  }
}
