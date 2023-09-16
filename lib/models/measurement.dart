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
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Measurement &&
        other.value == value &&
        other.unit == unit;
  }

  @override
  int get hashCode => value.hashCode ^ unit.hashCode;
}