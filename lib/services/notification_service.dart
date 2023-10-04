import 'package:e_commerce/models/notification_data.dart';
import 'package:e_commerce/utils/error_util.dart';

class NotificationService {
  //Later remove simulation adn use actual data
  Future<List<NotificationData>> fetchNotifications(int pageKey) async {
    try {
      await ErrorUtil.checkConnection();
      List<NotificationData> allNotifications = [];
      for (int i = 1; i <= 100; i++) {
        allNotifications.add(
          NotificationData(
            id: "$i",
            title: "Notification Title $i",
            body: "Notification Body $i",
            image: "https://picsum.photos/seed/picsum/100/100",
            isRead: i % 3 != 0,
            date: "${i}d",
          ),
        );
      }

      int pageSize = 10;
      int startIndex = (pageKey - 1) * pageSize;
      int endIndex = startIndex + pageSize;

      List<NotificationData> currentPageNotifications = allNotifications
          .sublist(startIndex, endIndex)
          .toList(growable: false);

      return currentPageNotifications;
    } catch (error) {
      rethrow;
    }
  }

  void removeNotification(String id) async {}

  void markAllNotificationAsRead() async {}

  void markNotificationAsRead(String id) async {}

  Future<int> getNumberOfUnreadNotification() async {
    return 5;
  }
}
