class NotificationData {
  String id;
  String title;
  String body;
  String image;
  bool isRead;
  String date;
  Function? onTap;

  NotificationData(
      {required this.id,
      required this.title,
      required this.body,
      required this.image,
      required this.isRead,
      required this.date,
      this.onTap});
}
