import 'language.dart';

class TermsAndConditions{
  int? id;
  String? title;
  String? body;
  TermsAndConditions({
    required this.id,
    required this.title,
    required this.body,
  });

  TermsAndConditions.fromJson(Map<String, dynamic> json) {
    var data = json['data'];
    id = data['id'];
    title = data['title'][Language.getLocaleCode()] ?? data['title']["en"];
    body = data['body'][Language.getLocaleCode()] ?? data['body']["en"];
  }

}