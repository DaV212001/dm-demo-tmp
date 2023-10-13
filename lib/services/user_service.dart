import 'dart:convert';

import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/utils/error_util.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  // User sendUser = User();
  // late Map userMap;
  // late List userLists;

  Future<http.Response> registerUser(User user) async {
    var response = await http.post(
        Uri.https("api.digitalmerkato.co", "/api/register"),
        headers: {
          "Content-type": "application/json"
        },
        body: json.encode(user.toJson())
    );
    print("new====res.body====${response.body}====res.body====new");
    return response;
  }

  static Future<User> fetchLoggedInUser() async {
    ErrorUtil.checkConnection();
    final SharedPreferences shared = await SharedPreferences.getInstance();
    var access_token = shared.getString(
        'access_token'); //Later store in secure storage
    final response = await http.get(
      Uri.parse("https://api.digitalmerkato.co/api/account"),
      headers: {
        "Content-type": "application/json",
        'Authorization': 'Bearer $access_token',
      },
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      print("1==user==${jsonData}");
      print("2==user==${response.body}");
      print("3==user==${jsonData['data']}");
      final user = User.fromJson(jsonData['data']);
      print("4==user==${user}");
      return user;
    } else {
      throw Exception(response.statusCode.toString());
    }
  }

  Future<http.Response> login(String email_or_phone, String password) async {
    print("loggin in");
    final response = await http.post(
      Uri.parse("https://api.digitalmerkato.co/api/login"),
      body: {
        'email_or_phone': email_or_phone,
        'password': password,
      },
    );
    var access_token = jsonDecode(response.body)['token'];
    final SharedPreferences shared = await SharedPreferences.getInstance();
    shared.setString(
        'access_token', access_token); //Later store in secure storage
    return response;
  }

  static void logout() async {
    final SharedPreferences shared = await SharedPreferences.getInstance();
    shared.remove('email');
    await shared.clear();
  }

  Future<http.Response> change_Password(String password,
      String new_password) async {
    final Uri url = Uri.parse(
        "https://api.digitalmerkato.co/api/change_password");
    final SharedPreferences shared = await SharedPreferences.getInstance();
    var access_token = shared.getString(
        'access_token'); //Later store in secure storage
    final body = {
      "password": password,
      "new_password": new_password
    };
    final response = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $access_token'
        }
        , body: jsonEncode(body));
    print("response = ${response.statusCode}");
    return response;
  }

  static Future<bool> userIsLoggedIn() async {
    final sharedPreferences =
    await SharedPreferences.getInstance();
    String? access_token = sharedPreferences.getString('access_token');
    print("token ============================= $access_token");
    return access_token != null;
  }

  void updateAddresses(User user) {

  }

}
