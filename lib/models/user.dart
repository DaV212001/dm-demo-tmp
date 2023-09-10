// To parse this JSON data, do
//
//     final person = personFromJson(jsonString);

import 'dart:convert';

User personFromJson(String str) => User.fromJson(json.decode(str));

String personToJson(User data) => json.encode(data.toJson());

class User {
  String first_name;
  String last_name;
  String email;
  String password;
  String phone_number;
  String country;
  String city;
  String profile_picture_url;
  User({
    required this.first_name,
    required this.last_name,
    required this.email,
    required this.password,
    required this.phone_number,
    required this.country,
    required this.city,
    required this.profile_picture_url
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
      first_name: json["first_name"],
      last_name: json["last_name"],
    email: json["email"],
    password: json["password"],
      phone_number: json["phone_number"],
    country: json["country"],
    city: json["city"],
      profile_picture_url: json["profile_picture_url"]
  );

  Map<String, dynamic> toJson() => {
    "first_name": first_name,
    "last_name": last_name,
    "email": email,
    "password": password,
    "phone_number": phone_number,
    "country": country,
    "city": city,
    "profile_picture_url": profile_picture_url
  };
}
