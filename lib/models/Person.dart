// To parse this JSON data, do
//
//     final person = personFromJson(jsonString);

import 'dart:convert';

Person personFromJson(String str) => Person.fromJson(json.decode(str));

String personToJson(Person data) => json.encode(data.toJson());

class Person {
  String firstName;
  String lastName;
  String email;
  String password;
  String phoneNumber;
  String country;
  String city;

  Person({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    required this.phoneNumber,
    required this.country,
    required this.city,
  });

  factory Person.fromJson(Map<String, dynamic> json) => Person(
    firstName: json["first_name"],
    lastName: json["last_name"],
    email: json["email"],
    password: json["password"],
    phoneNumber: json["phone_number"],
    country: json["country"],
    city: json["city"],
  );

  Map<String, dynamic> toJson() => {
    "first_name": firstName,
    "last_name": lastName,
    "email": email,
    "password": password,
    "phone_number": phoneNumber,
    "country": country,
    "city": city,
  };
}
