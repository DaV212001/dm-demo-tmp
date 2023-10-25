import 'dart:convert';

import 'package:e_commerce/models/to_be_displayed.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'item.dart';
import 'item_variation.dart';
class OrderItemVariation{
  int? item_variation_id;
  int quantity;
  int? location_id;
  String? location;

  OrderItemVariation({
   required this.item_variation_id,
    this.quantity = 0,
    this.location_id = 1,
    this.location = "Harar"
});
  Map<String, dynamic> toJson() {
    return {
      'item_variation_id': item_variation_id,
      'quantity': quantity,
      'location_id': location_id,
      'location': location
    };
  }

}

class Cart {


  static List<Item> items = [];
  static List<OrderItemVariation> orderItemVariations = [];
  static List<dynamic> sendOrder = [];
  static List<ToBeDisplayed> toBeDisplayed = [];
  static List<ItemVariation> itemVariations = [];
  static var toBeDisplayedCount = 0;
  static var num = 0;
  static void updateToBeDisplayedItemCount() {
    toBeDisplayedCount = 0;
    for (ToBeDisplayed toDisplay in toBeDisplayed) {
      toBeDisplayedCount += toDisplay.quantity;
    }
  }
  static ToBeDisplayed getItemToBeDisplayedAtIndex(int index) {
    return toBeDisplayed[index];
  }
  static List<Item> item = [];
  static List<ToBeDisplayed> decodeToBeDisplayed(String jsonString) {
    final toBeDisplayed = json.decode(jsonString) as List<dynamic>;
    return toBeDisplayed.map((items) => ToBeDisplayed.fromJson(items)).toList();
  }
  static void removeItemToBeDisplayedAtIndex(int index) {
    toBeDisplayed.remove(toBeDisplayed[index]);
    // updateItemCount();
    updateToBeDisplayedSharedPreference();
  }
  static updateToBeDisplayedSharedPreference() async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final jsonString0 = encodeToBeDisplayedItems(toBeDisplayed);
    await sharedPreferences.setString('toDisplayedItems', jsonString0);
  }
  static String encodeToBeDisplayedItems(List<ToBeDisplayed> cartItems) {
    return json
        .encode(Cart.toBeDisplayed.map((cartItem) => cartItem.toJson()).toList());
  }
  static double get getToBeDisplayedTotalPrice {
    double total = 0.0;
    for (ToBeDisplayed toDisplay in toBeDisplayed) {
      total += toDisplay.price * toDisplay.quantity;
    }
    return total;
  }  static void addToBeDisplayed(
      int selectedItemVariation,
      int item_id,
      int itemVariation_id,
      double price,
      String name,
      String thumbnail,
      String description
      ) async{

    ToBeDisplayed toDisplay = ToBeDisplayed(
      price: price,
      name: name,
      item_id: item_id,
      itemVariation_id: itemVariation_id,
      selectedItemVariation: selectedItemVariation,
      thumbnail: thumbnail,
      description: description
    );
    print("addToBeDisplayed");
    print("toBeDisplay = $toDisplay");
    final sharedPreferences = await SharedPreferences.getInstance();
    final jsonString = sharedPreferences.getString('toDisplayedItems') ?? '[]';
    toBeDisplayed = decodeToBeDisplayed(jsonString);
    int index = toBeDisplayed.indexWhere((itemInCart) => itemInCart.itemVariation_id == toDisplay.itemVariation_id);
    // If the item already exists in the cart, increment its quantity.
    if (index >= 0) {
      toBeDisplayed[index].quantity++;
      print("itemVariation Cart quantity = ${Cart.toBeDisplayed}");
    } else {
      // Add the item to the cart with a quantity of 1.
      toDisplay.quantity = 1;
      toBeDisplayed.add(toDisplay);
      print("itemVariation Cart new = ${Cart.toBeDisplayed}");
    }
    updateToBeDisplayedSharedPreference();
    // updateSharedPreference();
  }

  static void addOrderItemVariation(int itemVariation_id) async{
    OrderItemVariation newOrderItemVariation =
    OrderItemVariation(item_variation_id: itemVariation_id);

    print("addOrderItemVariation");
    print("itemVariation_id = $itemVariation_id");
    // final sharedPreferences = await SharedPreferences.getInstance();
    // final jsonString = sharedPreferences.getString('cartItems') ?? '[]';
    // items = decodeCartItems(jsonString);
    int index =
    orderItemVariations.indexWhere((orderItemVariation) =>
    orderItemVariation.item_variation_id == newOrderItemVariation.item_variation_id);

    // If the item already exists in the cart, increment its quantity.
    if (index >= 0) {
      orderItemVariations[index].quantity++;
      print("orderItemVariations Cart quantity increase = ${Cart.orderItemVariations}");
      for(int i=0;i<Cart.orderItemVariations.length;i++){
        print("Cart.orderItemVariations ${Cart.orderItemVariations[i]}");
        print("Cart.orderItemVariations ${Cart.orderItemVariations[i].item_variation_id}");
        print("Cart.orderItemVariations ${Cart.orderItemVariations[i].quantity}");
        print("======================================================================");
      }
    } else {
      // Add the item to the cart with a quantity of 1.
      newOrderItemVariation.quantity = 1;
      orderItemVariations.add(newOrderItemVariation);
      print("orderItemVariations Cart new = ${Cart.orderItemVariations}");
      for(int i=0;i<Cart.orderItemVariations.length;i++){
        print("Cart.orderItemVariations ${Cart.orderItemVariations[i]}");
        print("Cart.orderItemVariations ${Cart.orderItemVariations[i].item_variation_id}");
        print("Cart.orderItemVariations ${Cart.orderItemVariations[i].quantity}");
        print("======================================================================");
      }
    }
    // updateSharedPreference();
  }



  static void addItemVariation(ItemVariation itemVariation) async{
    print("addItemVariation");
    print("itemVariation = $itemVariation");
    // final sharedPreferences = await SharedPreferences.getInstance();
    // final jsonString = sharedPreferences.getString('cartItems') ?? '[]';
    // items = decodeCartItems(jsonString);
    int index = itemVariations.indexWhere((itemInCart) => itemInCart.id == itemVariation.id);
    // If the item already exists in the cart, increment its quantity.
    if (index >= 0) {
      itemVariations[index].quantity++;
      print("itemVariation Cart quantity = ${Cart.itemVariations}");
    } else {
      // Add the item to the cart with a quantity of 1.
      itemVariation.quantity = 1;
      itemVariations.add(itemVariation);
      print("itemVariation Cart new = ${Cart.itemVariations}");
    }
    // updateSharedPreference();
  }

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
      total += item.price * item.quantity;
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

// static fetchDataInCartScreen() async {
//   item.clear();
//   print("Fetch");
//   for(int i=0;i<Cart.orderItemVariations.length;i++){
//     // print("Item Id = ${Cart.orderItemVariations[i].item_id}");
//     // print("Item Variation Id = ${Cart.orderItemVariations[i].itemVariation_id}");
//     // print("Fetch $i");
//     try {
//       final response = await http.get(Uri.parse(
//           'https://api.digitalmerkato.co/api/product/${Cart.orderItemVariations[i].item_id}?populate=true'));
//       if (response.statusCode == 200) {
//         dynamic jsonData = json.decode(response.body);
//         final Item itemData = Item.fullFromJson(jsonData);
//         // print("itemData $itemData");
//         item.add(itemData);
//         // print("item $item");
//       } else {
//         throw Exception(response.statusCode.toString());
//       }
//     } catch (error) {
//       rethrow;
//     }
//   }
//
//   // item.clear();
//   // fetchData();
// }