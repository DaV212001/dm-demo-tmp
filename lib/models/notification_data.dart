import 'package:easy_localization/easy_localization.dart';
import 'package:moment_dart/moment_dart.dart';

class NotificationData {
  int id;
  String title;
  String body;
  bool isRead;
  DateTime date;
  Function? onTap;
  String? timeDifference;
  Moment? createdAt;

  NotificationData(
      {required this.id,
      required this.title,
      required this.body,
      required this.isRead,
      required this.date,
      this.onTap,
      this.timeDifference,
        this.createdAt
      });

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    Moment createdAtMoment = Moment.parse(json['created_at']);
    print(json['created_at']);
    print(createdAtMoment);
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
    print(time_differences);
    return NotificationData(
        id: json["id"],
        title: json["message"],
        body: json["message"],
        isRead: json["is_seen"] == 0 ? false : true,
        date: DateTime.parse(json['created_at']),
      timeDifference: time_differences,
      createdAt: createdAtMoment,
    );
  }
}
