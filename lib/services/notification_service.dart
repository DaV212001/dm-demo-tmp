import 'dart:convert';

import 'package:e_commerce/models/notification_data.dart';
import 'package:e_commerce/services/authorization_service.dart';
import 'package:e_commerce/utils/constants.dart';
import 'package:e_commerce/utils/error_util.dart';
import 'package:http/http.dart' as http;

class NotificationService {
  //Later remove simulation adn use actual data
  Future<List<NotificationData>> fetchNotifications(int pageKey) async {
    try {
      await ErrorUtil.checkConnection();
      print("hereeeeeeeeeeeee");
      final Uri url = Uri.parse(
          '${Constants.API}/product_notifications?page=$pageKey&paginate=15');
      final access_token = await AuthService.getAuthorizationToken();
      final response = await http.get(url, headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $access_token'
      });
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> products = jsonData["data"]["data"];
        final List<NotificationData> notifications =
            products.map((notification) {
          return NotificationData.fromJson(notification);
        }).toList();
        return notifications;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }


  void markAllNotificationAsRead() async {
    try {
      await ErrorUtil.checkConnection();
      final Uri url = Uri.parse(
          '${Constants.API}/read_all_product_notifications');
      final access_token = await AuthService.getAuthorizationToken();
      final response = await http.post(url, headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $access_token'
      });
      print(access_token);
      if (response.statusCode == 200) {
        print(response.body);
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  void markNotificationAsRead(String id) async {
    try {
      await ErrorUtil.checkConnection();
      final Uri url = Uri.parse(
          '${Constants.API}/read_product_notifications/$id');
      final access_token = await AuthService.getAuthorizationToken();
      final response = await http.post(url, headers: {
        'Authorization': 'Bearer $access_token'
      });
      if (response.statusCode == 200) {
        print(response.body);
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<int> getNumberOfUnreadNotification() async {
    return 5;
  }
}
