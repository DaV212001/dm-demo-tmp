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
}
