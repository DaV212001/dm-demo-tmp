class FAQ{
  int? id;
  String? title;
  String? body;
  FAQ({
    required this.id,
    required this.title,
    required this.body,
  });

  FAQ.fromJson(Map<String, dynamic> json) {
    print("FAQ.fromJson $json");
    id = json['id'];
    title = json['title'];
    body = json['body'];
  }

}