class ToBeDisplayed{
  int selectedItemVariation;
  int? item_id;
  int? itemVariation_id;
  int quantity = 0;
  double price;
  String name;
  String thumbnail;
  String description;

  ToBeDisplayed({
    required this.price,
    this.quantity = 0,
    required this.name,
    required this.thumbnail,
    required this.selectedItemVariation,
    required this.item_id,
    required this.itemVariation_id,
    required this.description
  });
  factory ToBeDisplayed.fromJson(Map<String, dynamic> json) {
    return ToBeDisplayed(
        item_id: json["item_id"],
        name: json["name"],
        price: json["price"].toDouble(),
        quantity: json['quantity'],
        itemVariation_id: json["itemVariation_id"],
        description: json["description"],
        thumbnail: json["thumbnail"],
      selectedItemVariation: json["selectedItemVariation"]
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'itemVariation_id': itemVariation_id,
      'item_id': item_id,
      'name': name,
      'description': description,
      'quantity': quantity,
      'price': price,
      'thumbnail': thumbnail,
      'selectedItemVariation': selectedItemVariation
    };
  }
}