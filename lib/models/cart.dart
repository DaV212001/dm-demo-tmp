import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'item.dart';

class Cart {
  static List<Item> items = [];
  static var num = 0;

  static void updateItemCount() {
    num = 0;
    for (Item item in items) {
      num += item.quantity;
    }
  }

  static String encodeCartItems(List<Item> cartItems) {
    return json
        .encode(Cart.items.map((cartItem) => cartItem.toJson()).toList());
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


  static void addItem(Item item) async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final jsonString = sharedPreferences.getString('cartItems') ?? '[]';
    items = decodeCartItems(jsonString);
    int index = items.indexWhere((itemInCart) => itemInCart.id == item.id);

    // If the item already exists in the cart, increment its quantity.
    if (index >= 0) {
      items[index].quantity++;
    } else {
      // Add the item to the cart with a quantity of 1.
      item.quantity = 1;
      items.add(item);
    }
    updateSharedPreference();
  }

  static Item getItemAtIndex(int index) {
    return items[index];
  }

  static void incrementItemAtIndex(int index) {
    items[index].quantity++;
    updateItemCount();
    updateSharedPreference();
  }

  static void decrementItemAtIndex(int index) {
    items[index].quantity--;
    if (items[index].quantity == 0) {
      items.remove(items[index]);
    }
    updateItemCount();
    updateSharedPreference();
  }

  static void removeItemAtIndex(int index) {
    items.remove(items[index]);
    updateItemCount();
    updateSharedPreference();
  }

  static updateSharedPreference() async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final jsonString0 = encodeCartItems(items);
    await sharedPreferences.setString('cartItems', jsonString0);
  }

}

