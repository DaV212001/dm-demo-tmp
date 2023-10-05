import 'package:e_commerce/models/language.dart';

class Measurement{
  final dynamic value;
  final String? unit;

  Measurement({required this.value, this.unit});

  @override
  String toString() {
    if (unit == null) {
      return value.toString();
    }
    return '$value $unit';
  }

  factory Measurement.fromJson(Map<String, dynamic> json) {
    return Measurement(
      value: json['value'][Language.getLocaleCode()] ?? json['value']["en"],
      unit: json['unit'][Language.getLocaleCode()] ?? json['unit']["en"],
    );
  }
}