import 'address.dart';

class Order{
  String picture;
  String itemName;
  double price;
  int quantity;
  DateTime date;
  Address address;
  int status;
  Order(
      {
        required this.picture,
        required this.itemName,
        required this.price,
        required this.quantity,
        required this.date,
        required this.address,
        this.status = StatusProcessing
      });

  static const int StatusProcessing = 0;
  static const int StatusShipped = 1;
  static const int StatusDelivered = 2;
}