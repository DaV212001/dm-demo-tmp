import 'dart:convert';

import 'package:e_commerce/models/user.dart';
import 'package:http/http.dart' as http;

class UserService{
  User sendUser = User();
  late Map userMap;
  late List userLists;
  Future<void> registeration(User user) async{

    var res = await http.post(
        Uri.https("reqres.in", "api/users"),
        headers: {
          "Content-type":"application/json"
        },
        body: json.encode(user.toJson())
    );
    print("new====res.body====${res.body}====res.body====new");
    var r = json.decode(res.body);
    // User newUser = User.fromJson(r);
  }

  Future<void> updateAddresses(User user) async{

  }




}

