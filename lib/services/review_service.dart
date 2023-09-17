import 'package:e_commerce/models/review.dart';
import 'package:intl/intl.dart';

import '../models/user.dart';

class ReviewService {
  Future<List<Review>> fetchReviews() async {
    await Future.delayed(const Duration(microseconds: 500));

    List<Map<String, dynamic>> jsonData = [
      {
        "title": "Great product",
        "user": {"first_name":"Eve","last_name":"Holt","avatar":"https://reqres.in/img/faces/4-image.jpg"},
        "rating": 5,
        "time": "2023-09-07 15:30",
        "body": "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla a ligula eu tellus iaculis vehicula. Sed non ex eu arcu euismod viverra. Integer quis mauris nec velit malesuada interdum vel id mi. Nulla facilisi. Praesent varius leo vel augue efficitur facilisis. Aenean sit amet libero nec nunc iaculis ullamcorper in vel dui."
      },
      {
        "title": "Excellent choice",
        "user": {"first_name":"Emma","last_name":"Wong","avatar":"https://reqres.in/img/faces/3-image.jpg"},
        "rating": 4,
        "time": "2023-09-06 14:45",
        "body": "This is a really good product. Sed cursus quam eu sagittis varius. Sed at orci eu massa convallis hendrerit. Integer hendrerit, leo vel scelerisque auctor, est felis tempor arcu, a convallis tortor dolor non dolor."
      },
      {
        "title": "Not so great",
        "user": {  "first_name": "Janet", "last_name": "Weaver", "avatar": "https://reqres.in/img/faces/2-image.jpg"
        },
        "rating": 2,
        "time": "2023-09-05 11:20",
        "body": "I expected better quality for the price. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Quisque feugiat quam eu nisl luctus rhoncus. In at dui vestibulum, auctor odio ac, posuere elit. Cras ultrices, libero in facilisis finibus, felis turpis convallis sapien, ut euismod velit libero in justo."
      },
    ];

    final List<Review> listOfReviews = jsonData.map((reviewData) {
      return Review(
        title: reviewData["title"],
        user: User(
          first_name: reviewData["user"]["first_name"],
          last_name: reviewData["user"]["last_name"],
          city: "",
          country: "",
          password: "",
          phone_number: "",
          email: "",
          profile_picture_url: reviewData["user"]["avatar"]
        ),
        rating: reviewData["rating"],
        time: DateFormat("yyyy-MM-dd HH:mm").parse(reviewData["time"]),
        body: reviewData["body"],
      );
    }).toList();

    return listOfReviews;
  }
}
