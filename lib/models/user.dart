// To parse this JSON data, do
//
//     final person = personFromJson(jsonString);

import 'dart:convert';

User personFromJson(String str) => User.fromJson(json.decode(str));

String personToJson(User data) => json.encode(data.toJson());

class User {
  String firstName;
  String lastName;
  String email;
  String password;
  String phoneNumber;
  String country;
  String city;
  String profilePictureUrl;


  User({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    required this.phoneNumber,
    required this.country,
    required this.city,
    required this.profilePictureUrl,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    firstName: json["first_name"],
    lastName: json["last_name"],
    email: json["email"],
    password: json["password"],
    phoneNumber: json["phone_number"],
    country: json["country"],
    city: json["city"],
    profilePictureUrl: json["profilePictureUrl"]
  );

  Map<String, dynamic> toJson() => {
    "first_name": firstName,
    "last_name": lastName,
    "email": email,
    "password": password,
    "phone_number": phoneNumber,
    "country": country,
    "city": city,
    "profilePictureUrl": profilePictureUrl,
  };
}
