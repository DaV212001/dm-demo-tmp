class Address {
  int? id;
  String country;
  String city;
  String subCity;
  String woreda;
  String? other;

  Address(
      {this.id,
      required this.country,
      required this.city,
      required this.subCity,
      required this.woreda,
      this.other});
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'country': country,
      'city': city,
      'subCity': subCity,
      'woreda':woreda,
      'other':other
    };
  }
  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
        id: json['id'],
        country: json['country'],
        city: json['city'],
        subCity: json['subCity'],
        woreda: json['woreda'],
        other: json['other']
    );
  }
}
