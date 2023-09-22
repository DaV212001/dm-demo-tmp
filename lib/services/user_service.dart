import 'dart:convert';

import 'package:e_commerce/models/user.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class UserService{
  User sendUser = User();
  late Map userMap;
  late List userLists;
  Future<http.Response> registeration(User user) async{
    // reqres.in api/users
    var response = await http.post(
        Uri.https("api.digitalmerkato.co", "/api/register"),
        headers: {
          "Content-type":"application/json"
        },
        body: json.encode(user.toJson())
    );
    print("new====res.body====${response.body}====res.body====new");
    var r = json.decode(response.body);
    return response;
  }

  Future<User> fetchUser() async {
    final SharedPreferences shared = await SharedPreferences.getInstance();
    var access_token = shared.getString('access_token');
    var token = User.token;
    print("=====token===========${token}");
    final response = await http.get(
      Uri.parse("https://api.digitalmerkato.co/api/account"),
      headers: {
        "Content-type":"application/json",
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
      throw Exception('Failed to fetch user data');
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
      User.token = access_token;
      final SharedPreferences shared = await SharedPreferences.getInstance();
      shared.setString('access_token', access_token);
      return response;

  }

  void updateAddresses(User user) {

  }
  Future<http.Response> change_Password(String password, String new_password) async {
    final Uri url = Uri.parse("https://api.digitalmerkato.co/api/change_password");
    final SharedPreferences shared = await SharedPreferences.getInstance();
    var access_token = shared.getString('access_token');
    final body = {
      "password" : password,
      "new_password" : new_password
    };
    var token = User.token;
    print("token = ${token}");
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
}

