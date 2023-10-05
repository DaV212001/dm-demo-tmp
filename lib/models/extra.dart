import 'package:flutter/cupertino.dart';

class Extra {
  IconData icon;
  String title;
  String description;
  String body;

  Extra(
      {required this.icon,
      required this.title,
      required this.description,
      required this.body});

  factory Extra.fromJson(Map<String, dynamic> json) {
    return Extra(
      icon: IconData(json['icon'], fontFamily: 'MaterialIcons'),
      // Assuming 'icon' is the code point
      title: json['title'],
      description: json['description'],
      body: json['body'],
    );
  }

  @override
  String toString() {
    return 'Extra{icon: $icon, title: $title, description: $description, body: $body}';
  }
}
