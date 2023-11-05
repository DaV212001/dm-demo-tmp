import 'language.dart';

class PrivacyPolicy{
  int? id;
  String? title;
  String? body;
  PrivacyPolicy({
    required this.id,
    required this.title,
    required this.body,
  });

  PrivacyPolicy.fromJson(Map<String, dynamic> json) {
    var data = json['data'];
    id = data['id'];
    title = data['title'][Language.getLocaleCode()] ?? data['title']['en'];
    body = data['body'][Language.getLocaleCode()] ?? data['body']['en'];
  }
}