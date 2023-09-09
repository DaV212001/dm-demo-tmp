import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/models/user.dart';
import 'package:intl/intl.dart';

class ReviewService {
  Future<List<Review>> fetchReviews() async {
    await Future.delayed(const Duration(seconds: 2));

    List<Map<String, dynamic>> jsonData = [
      {
        "title": "Great product",
        "user": {"name": "John Doe", "profilePictureUrl": "assets/images/avatar-1.jpg"},
        "rating": 5,
        "time": "2023-09-07 15:30",
        "body": "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla a ligula eu tellus iaculis vehicula. Sed non ex eu arcu euismod viverra. Integer quis mauris nec velit malesuada interdum vel id mi. Nulla facilisi. Praesent varius leo vel augue efficitur facilisis. Aenean sit amet libero nec nunc iaculis ullamcorper in vel dui."
      },
      {
        "title": "Excellent choice",
        "user": {"name": "Alice Smith", "profilePictureUrl": "assets/images/avatar-2.jpg"},
        "rating": 4,
        "time": "2023-09-06 14:45",
        "body": "This is a really good product. Sed cursus quam eu sagittis varius. Sed at orci eu massa convallis hendrerit. Integer hendrerit, leo vel scelerisque auctor, est felis tempor arcu, a convallis tortor dolor non dolor."
      },
      {
        "title": "Not so great",
        "user": {"name": "Jessica Dey", "profilePictureUrl": "assets/images/avatar-3.jpg"},
        "rating": 2,
        "time": "2023-09-05 11:20",
        "body": "I expected better quality for the price. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Quisque feugiat quam eu nisl luctus rhoncus. In at dui vestibulum, auctor odio ac, posuere elit. Cras ultrices, libero in facilisis finibus, felis turpis convallis sapien, ut euismod velit libero in justo."
      },
    ];

    final List<Review> listOfReviews = jsonData.map((reviewData) {
      return Review(
        title: reviewData["title"],
        user: User(
          name: reviewData["user"]["name"],
          profilePictureUrl : reviewData["user"]["profilePictureUrl"],
        ),
        rating: reviewData["rating"],
        time: DateFormat("yyyy-MM-dd HH:mm").parse(reviewData["time"]),
        body: reviewData["body"],
      );
    }).toList();

    return listOfReviews;
  }
}
