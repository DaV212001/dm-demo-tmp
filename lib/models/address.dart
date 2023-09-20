class Address {
  String country;
  String city;
  String subCity;
  String woreda;
  String? other;

  Address(
      {required this.country,
      required this.city,
      required this.subCity,
      required this.woreda,
      this.other});
}
