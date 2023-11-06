class NotificationData {
  int id;
  String title;
  String body;
  bool isRead;
  DateTime date;
  Function? onTap;

  NotificationData(
      {required this.id,
      required this.title,
      required this.body,
      required this.isRead,
      required this.date,
      this.onTap});

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
        id: json["id"],
        title: json["message"],
        body: json["message"],
        isRead: json["is_seen"] == 0 ? false : true,
        date: DateTime.parse(json['created_at']));
  }
}
