import 'package:e_commerce/models/language.dart';

class ItemType {
  final String name; //phone,laptop,jeans
  final List<String> variationFields;

  //["ram","size","color"]

  ItemType({required this.name, required this.variationFields});

  factory ItemType.fromJson(Map<String, dynamic> json) {
    List<String?> variationFieldsLang =
        List<String?>.from(json['variationFields'][Language.getLocaleCode()]);
    List<String?> variationFieldsEnglish =
        List<String?>.from(json['variationFields']["en"]);
    List<String> variationFields=[];
    for (int i = 0; i < variationFieldsLang.length; i++) {
      variationFields.add(
          variationFieldsLang[i] ?? variationFieldsEnglish[i]!
      );
    }
    return ItemType(
      name: json['type'][Language.getLocaleCode()] ?? json['type']["en"],
      variationFields: variationFields != []
          ? variationFields
          : json['variationFields']["en"],
    );
  }

  @override
  String toString() {
    return 'ItemType{name: $name, variationFields: $variationFields}';
  }
}
