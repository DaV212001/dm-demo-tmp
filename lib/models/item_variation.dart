import 'package:e_commerce/models/measurement.dart';

class ItemVariation {
  List<Measurement> measurements;
  double price;
  int quantity;
  List<String>? images;

  ItemVariation({
    required this.measurements,
    required this.price,
    required this.quantity,
    this.images,
  });
}
