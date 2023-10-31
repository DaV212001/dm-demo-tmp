class NotificationData {
  String id;
  String title;
  String body;
  bool isRead;
  String date;
  Function? onTap;

  NotificationData(
      {required this.id,
      required this.title,
      required this.body,
      required this.isRead,
      required this.date,
      this.onTap});
}
