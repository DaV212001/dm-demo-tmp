import 'package:e_commerce/utils/filled_data.dart';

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

  factory Order.fromJson(Map<String, dynamic> json) {
    print("here");
    double price = json["discount_price"].toDouble();
    print(price);
    print("hereeeeeeeeee");
    return Order(
      picture: FilledData.image,
      itemName: FilledData.orderName,
      price: json["discount_price"].toDouble(),
      status: StatusProcessing,
      quantity: json["quantity"].toInt(),
      address: Address(
        name: json["location"],
        type: Address.TEXT_ADDRESS,
      ),
      date: DateTime.parse(json['created_at'] ?? FilledData.date),
    );
  }

}