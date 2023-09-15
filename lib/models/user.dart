import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  String? first_name;
  String? last_name;
  String? email;
  String? password;
  String? phone_number;
  String? country;
  String? city;
  String? profile_picture_url;
  String? id;
  String? createdAt;
  User({
    this.first_name,
    this.last_name,
    this.email,
    this.password,
    this.phone_number,
    this.country,
    this.city,
    this.profile_picture_url,
    this.id,
    this.createdAt
  });
  factory User.fromJson(Map<String, dynamic> json)=>_$UserFromJson(json);
  Map<String, dynamic> toJson()=>_$UserToJson(this);

}
