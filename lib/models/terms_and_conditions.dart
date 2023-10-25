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
    print("TermsAndConditions.fromJson $json");
    id = json['id'];
    title = json['title'];
    body = json['body'];
  }

}