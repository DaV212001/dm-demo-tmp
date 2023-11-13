import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/utils/constants.dart';
import 'package:e_commerce/utils/filled_data.dart';

import '../services/item_service.dart';
import 'address.dart';
import 'item.dart';

class Order {
  int quantity;

  int item_variation_id;
  String? picture;
  String? itemName;
  double? price;
  DateTime? date;
  Address? address;
  int? status;

  Order(
      {required this.item_variation_id,
      this.quantity = 0,
      this.picture,
      this.itemName,
      this.price,
      this.date,
      this.address,
      this.status = StatusProcessing});

  static const int StatusProcessing = 0;
  static const int StatusShipped = 1;
  static const int StatusDelivered = 2;

  static late Future<Item> item;

  static Future<Item> fetchData(int id) async {
    print("fetchData");
    try {
      final itemService = ItemService();
      final itemData = await itemService.fetchItemById(id);
      print("itemData = $itemData");
      // item = itemData;
      return itemData;
    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    // double price = json["discount_price"].toDouble();
    // print(price);
    print("hereeeeeeeeee");
    // item = fetchData(json["item_id"]);
    print(json);
    return Order(
      item_variation_id: json["item_variation_id"],
      picture: json["product"]['image'] != null
          ? Constants.ImageAPI + json["product"]['image']
          : FilledData.image,
      itemName: json["product"]['name'][Language.getLocaleCode()] ??
          FilledData.orderName,
      price: json["discount_price"] != null
          ? json["discount_price"].toDouble()
          : 0,
      status: json['order_status_id'] ?? StatusProcessing,
      quantity: json["quantity"].toInt(),
      address: json["location_id"] != null
          ? Address.fromOrderJson(json["location_id"])
          : Address(
              name: json["location"],
              type: Address.TEXT_ADDRESS,
            ),
      date: DateTime.parse(json['created_at'] ?? FilledData.date),
    );
  }
}
