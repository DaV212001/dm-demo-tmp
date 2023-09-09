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
}
