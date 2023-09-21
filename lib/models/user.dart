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
  int? id;
  String? profile_picture = null;
  String? email_verified_at = null;
  String? role = null;
  String? created_at = null;
  String? updated_at = null;



  User({
    this.first_name,
    this.last_name,
    this.email,
    this.password,
    this.phone,
    this.id,
    this.profile_picture = null,
    this.email_verified_at = null,
    this.role = null,
    this.created_at = null,
    this.updated_at = null
  });
  factory User.fromJson(Map<String, dynamic> json)=>_$UserFromJson(json);
  Map<String, dynamic> toJson()=>_$UserToJson(this);

}
