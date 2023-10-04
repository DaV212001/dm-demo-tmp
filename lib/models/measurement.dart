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
}