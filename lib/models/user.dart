import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  String? first_name;
  String? last_name;
  String? email;
  String? password;
  String? phone;
  static String? token;
  User({
    this.first_name,
    this.last_name,
    this.email,
    this.password,
    this.phone
  });
  factory User.fromJson(Map<String, dynamic> json)=>_$UserFromJson(json);
  Map<String, dynamic> toJson()=>_$UserToJson(this);

}
