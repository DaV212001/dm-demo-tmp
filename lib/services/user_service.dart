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
    // User newUser = User.fromJson(r);
    return response;
  }


  Future<Map<String, dynamic>> getUserData() async {
    final SharedPreferences shared = await SharedPreferences.getInstance();
    var access_token = shared.getString('access_token');
    var token = User.token;
    print("=====token===========${token}");
    // Make a request to the user endpoint of the API.
    final response = await http.get(
      Uri.parse("https://api.digitalmerkato.co/api/account"),
      headers: {
        "Content-type":"application/json",
        'Authorization': 'Bearer $token',
      },
    );

    // Check the response status code.
    if (response.statusCode == 200) {
      // The request was successful.
      final userData = jsonDecode(response.body)['data'];
      print('response.body===== ${response.body}====');
      print('userData===== ${userData}====');
      print("userData101==========${userData["data"]}");
      return userData;
    } else {
      // The request failed.
      throw Exception('Failed to get user data');
    }
  }


}

