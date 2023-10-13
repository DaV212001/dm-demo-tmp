import 'dart:convert';

import 'package:e_commerce/models/user.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'authorization_service.dart';

class UserService {

  Future<http.Response> registerUser(User user) async {
    var response = await http.post(
        Uri.https("api.digitalmerkato.co", "/api/register"),
        headers: {
          "Content-type": "application/json"
        },
        body: json.encode(user.toJson())
    );
    print("Response Body  == ${response.body} == Response Body");
    return response;
  }

  Future<User> fetchLoggedInUser() async {

    final access_token = await AuthService.getAuthorizationToken();
    final response = await http.get(
      Uri.parse("https://api.digitalmerkato.co/api/account"),
      headers: {
        "Content-type": "application/json",
        'Authorization': 'Bearer $access_token',
      },
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      print("User Date Retrieved ${jsonData['data']}");
      final user = User.fromJson(jsonData['data']);
      return user;
    } else {
      throw Exception(response.statusCode.toString());
    }
  }

  Future<http.Response> login(String email_or_phone, String password) async {
    print("Logging in");
    final response = await http.post(
      Uri.parse("https://api.digitalmerkato.co/api/login"),
      body: {
        'email_or_phone': email_or_phone,
        'password': password,
      },
    );
    var access_token = jsonDecode(response.body)['token'];
    await  AuthService.setAuthorizationToken(access_token);
    print("Login token = ${access_token}");
    return response;
  }

  static void logout() async {
    print("Logging out");
    final SharedPreferences shared = await SharedPreferences.getInstance();
    await shared.clear();
    await AuthService.logout();
  }

  Future<http.Response> change_Password(String password,
      String new_password) async {
    print("Changing password");
    final Uri url = Uri.parse(
        "https://api.digitalmerkato.co/api/change_password");

    final access_token = await AuthService.getAuthorizationToken();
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

  Future<http.Response> updateUserAccount(
      String first_name, String last_name) async {

    final Uri url = Uri.parse(
        "https://api.digitalmerkato.co/api/change_password");

    final access_token = await AuthService.getAuthorizationToken();

    final body = {
      "first_name": first_name,
      "last_name": last_name,
      "profile_picture": null
    };

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $access_token'
      },
      body: jsonEncode(body),
    );

    return response;
  }

  static Future<bool> userIsLoggedIn() async {
    print("Checking login status");
    var isLoggedIn = await AuthService.isUserLoggedIn();

    return isLoggedIn;
  }

  void updateAddresses(User user) {

  }

}
