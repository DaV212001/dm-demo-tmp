import 'package:e_commerce/models/language.dart';

class Extra {
  String title;
  String description;
  String body;

  Extra({required this.title, required this.description, required this.body});

  factory Extra.fromJson(Map<String, dynamic> json) {
    return Extra(
      title: json['name'][Language.getLocaleCode()] ?? json['name']["en"],
      description: json['description'][Language.getLocaleCode()] ??
          json['description']["en"],
      body: json['value'][Language.getLocaleCode()] ?? json['value']["en"],
    );
  }
}
