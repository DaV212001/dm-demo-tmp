import '../utils/filled_data.dart';
import 'item_variation.dart';
import 'language.dart';

class ItemCart{

  int id;
  String name;
  String thumbnailUrl;
  double price;
  int quantity = 0;

  ItemCart({
    required this.id,
    required this.name,
    required this.thumbnailUrl,
    required this.price,
    this.quantity = 0
});

  factory ItemCart.fullCartFromJson(Map<String, dynamic> json) {
    var itemData = json['data'];
    final firstItemVariationJson =
    ItemVariation.fromJson(itemData['item_variation'][0]);
    final List<dynamic> reviews = itemData['customer_reviews']["data"] as List;
    return ItemCart(
        id: itemData['id'],
        name:
        itemData['name'][Language.getLocaleCode()] ?? itemData['name']["en"],
        thumbnailUrl: itemData['thumbnailUrl'] ?? FilledData.image,
      price: firstItemVariationJson.price,

    );
  }
}