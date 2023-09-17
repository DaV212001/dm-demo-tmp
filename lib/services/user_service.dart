import 'dart:convert';

import 'package:e_commerce/models/user.dart';
import 'package:http/http.dart' as http;

class UserService{
  User sendUser = User();
  late Map<String, dynamic> userMap;
  Future<Map<String, dynamic>> registeration(User user) async{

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
    userMap = Map<String, dynamic>.of(r);
    print("new====userMap====${userMap}====userMap====new");
    newUser = User.fromJson(r);
    sendUser = newUser;
    print("new====newUser====${newUser}====res.body====new");
    return userMap;
  }
  User getUser(){
    return sendUser;
  }
  Map<String, dynamic> getMappedUser(){
    return userMap;
  }
}

