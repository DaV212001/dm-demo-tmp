import 'dart:convert';

import 'package:e_commerce/models/user.dart';
import 'package:http/http.dart' as http;

class UserService{
  User sendUser = User();
  Future<http.Response?> registeration(User user) async{

    var res = await http.post(
        Uri.https("reqres.in", "api/users"),
        headers: {
          "Content-type":"application/json"
        },
        body: json.encode(user.toJson())
    );
    User newUser = User();
    print("new====res.body====${res.body}====res.body====new");
    var r = json.decode(res.body);
    // user = r;
    newUser = User.fromJson(r);
    sendUser = newUser;
    return res;
  }
  User getUser(){
    return sendUser;
  }
}

