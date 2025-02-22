import 'item_variation.dart';
import 'language.dart';

class ItemCart {
  int id;
  String name;
  String thumbnailUrl;
  num price;
  int quantity = 0;

  ItemCart(
      {required this.id,
      required this.name,
      required this.thumbnailUrl,
      required this.price,
      this.quantity = 0});

  factory ItemCart.fullCartFromJson(Map<String, dynamic> json) {
    var itemData = json['data'];
    final firstItemVariationJson =
        ItemVariation.fromJson(itemData['item_variation'][0]);
    return ItemCart(
      id: itemData['id'],
      name:
          itemData['name'][Language.getLocaleCode()] ?? itemData['name']["en"],
      thumbnailUrl: itemData['thumbnailUrl'] ?? "",
      price: firstItemVariationJson.price,
    );
  }
}
