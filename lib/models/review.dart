import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/utils/filled_data.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:moment_dart/moment_dart.dart';

class Review {
  int? productId;
  int id;
  String title;
  User user;
  int rating;
  DateTime time;
  String body;
  final String? timeDifference;
  Moment? createdAt;

  Review(
      {required this.id,
      required this.title,
      required this.user,
      required this.rating,
      required this.time,
      required this.body,
      this.timeDifference,
        this.createdAt
      });

  factory Review.fromJson(Map<String, dynamic> json) {
    // print("hereeeeeeeeeeeeeeeee at review");
    Moment createdAtMoment = Moment.parse(json['created_at']);
    // print('Review.fromJson ${json['created_at']}');
    // print('Review.fromJson $createdAtMoment');
    Moment now = Moment.now();
    Duration duration = now.difference(createdAtMoment);
    int totalSeconds = duration.inSeconds;
    int day = duration.inDays;
    int hour = (duration.inHours % 24);
    int minute = (duration.inMinutes % 60);
    int second = (totalSeconds % 60);
    String time_differences;

    if (day > 0) {
      time_differences = '${day.toString()} ${tr('days')}';
    } else if (hour > 0) {
      time_differences = '${hour.toString()} ${tr('hour')}';
    } else if (minute > 0) {
      time_differences = '${minute.toString()} ${tr('minute')}';
    } else {
      time_differences = '${second.toString()} ${tr('second')}';
    }
    // print(time_differences);

    return Review(
      id: json["id"],
      title: json['title'],
      user: User.fromReviewJson(json['user']),
      rating: int.parse(json['rating']),
      time: DateTime.parse(json['created_at'] ?? FilledData.date),
      body: json['body'] ?? FilledData.reviewBody,
      timeDifference: time_differences,
      createdAt: createdAtMoment,
    );
  }
}
