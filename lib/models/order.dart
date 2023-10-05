import 'address.dart';

class Order{
  String pictureUrl;
  String itemName;
  double price;
  int quantity;
  String date;
  bool delivered;
  Address address;
  Order(
      {
        required this.pictureUrl,
        required this.itemName,
        required this.price,
        required this.quantity,
        required this.date,
        required this.address,
        required this.delivered
      });
}