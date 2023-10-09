import 'package:e_commerce/models/language.dart';

class ItemType {
  final String name; //phone,laptop,jeans
  final List<String> variationFields;

  //["ram","size","color"]

  ItemType({required this.name, required this.variationFields});

  factory ItemType.fromJson(Map<String, dynamic> json) {
    return ItemType(
      name: json['type'][Language.getLocaleCode()] ?? json['type']["en"],
      variationFields: List<String>.from(json['variationFields']
              [Language.getLocaleCode()] ??
          json['variationFields']["en"]),
    );
  }

  @override
  String toString() {
    return 'ItemType{name: $name, variationFields: $variationFields}';
  }
}
