import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/utils/filled_data.dart';
import '../services/item_service.dart';
import 'address.dart';
import 'item.dart';

class Order{
  int quantity;
  int? location_id;
  String? location;
  String? latitude;
  String? longitude;
  int item_variation_id;
  String? picture;
  String? itemName;
  double? price;
  DateTime? date;
  Address? address;
  int? status;
  Order(
      {
        required this.item_variation_id,
        this.quantity = 0,
        this.location_id = 1,
        this.location = "Harar",
        this.latitude = "1.111212",
        this.longitude = "12.221",

        this.picture,
        this.itemName,
        this.price,
        this.date,
        this.address,
        this.status = StatusProcessing
      });

  Map<String, dynamic> toJson() {
    return {
      'item_variation_id': item_variation_id,
      'quantity': quantity,
      'location_id': location_id,
      'location': location,
      'latitude': latitude,
      'longitude': longitude
    };
  }
  factory Order.fromMyOrdersJson(Map<String, dynamic> json) {
    return Order(
        item_variation_id: json["item_variation_id"],
        quantity: json["quantity"],
        location_id: json["location_id"],
        location: json["location"],
        latitude: json['latitude'],
        longitude: json['longitude']
    );
  }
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

    return Order(
      item_variation_id: json["item_variation_id"],
      picture: json["product"]['image']??FilledData.image,
      itemName: json["product"]['name'][Language.getLocaleCode()] ?? FilledData.orderName,
      price: json["discount_price"]!=null?json["discount_price"].toDouble():0,
      status: json['order_status_id']?? StatusProcessing,
      quantity: json["quantity"].toInt(),
      address: json["location_id"]!=null? Address.fromOrderJson(json["location_id"]) : Address(
        name: json["location"],
        type: Address.TEXT_ADDRESS,
      ),
      date: DateTime.parse(json['created_at'] ?? FilledData.date),
    );
  }

}