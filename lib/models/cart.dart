import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'item.dart';

class Cart {
  static late List<Item> items = [];
  static var num = 0;
  static void updateItemCount(){
    num = 0;
    for (Item item in items) {
      num += item.quantity;
    }
  }
  static String encodeCartItems(List<Item> cartItems) {
    return json.encode(Cart.items.map((cartItem) => cartItem.toJson()).toList());
  }

  static List<Item> decodeCartItems(String jsonString) {
    final cartItems = json.decode(jsonString) as List<dynamic>;
    return cartItems.map((cartItem) => Item.fromJson(cartItem)).toList();
  }
  static Future<List<Item>> getCartItems() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final jsonString = sharedPreferences.getString('cartItems') ?? '[]';
    final cartItems = Cart.decodeCartItems(jsonString);
    Cart.items = cartItems;
    return cartItems;
  }

  static double get getTotalPrice {
    double total = 0.0;
    for (Item item in items) {
      total += item.price! * item.quantity;
    }
    return total;
  }
}









// class Cart {
//   final List<Item> items;
//   double totalPrice;
//
//   Cart({this.items = const [], this.totalPrice = 0.0});
//
//   static void addItem(Item item) {
//     Cart cart = Cart();
//     if (cart.items.isEmpty) {
//     print("====${cart.items[0].name}====");
//       // The cart is empty. Add the first item.
//       cart.items.add(item);
//     cart.totalPrice += item.price!;
//     } else {
//       // The cart is not empty. Add the item to the end of the list.
//       cart.items.add(item);
//     }
//   }
//
//   static void removeItem(Item item) {
//     Cart cart = Cart();
//     cart.items.remove(item);
//     cart.totalPrice -= item.price!;
//   }
//
//   static List<Item> get getItems => Cart().items;
// }
