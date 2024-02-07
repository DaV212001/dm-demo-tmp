class CartItems {
  int selectedItemVariation;
  int? item_id;
  int? itemVariation_id;
  int quantity = 0;
  double price;
  String name;
  String thumbnail;
  String description;
  String deliveryName;
  double distancePrice;
  double weightPrice;
  double initialPrice;
  double weight;
  int delivery_type_id;

  CartItems({
    required this.price,
    this.quantity = 0,
    required this.name,
    required this.thumbnail,
    required this.selectedItemVariation,
    required this.item_id,
    required this.itemVariation_id,
    required this.description,
    required this.deliveryName,
    required this.distancePrice,
    required this.weightPrice,
    required this.weight,
    required this.initialPrice,
    required this.delivery_type_id
  });

  factory CartItems.fromJson(Map<String, dynamic> json) {
    print(json['delivery_type_id']);
    return CartItems(
      item_id: json["item_id"],
      name: json["name"],
      price: json["price"].toDouble(),
      quantity: json['quantity'],
      itemVariation_id: json["itemVariation_id"],
      description: json["description"],
      thumbnail: json["thumbnail"],
      selectedItemVariation: json["selectedItemVariation"],
      deliveryName: json["deliveryName"],
      distancePrice: json["distancePrice"],
      weightPrice: json["weightPrice"],
      initialPrice: json["initialPrice"],
        weight: json['weight'],
        delivery_type_id:json['delivery_type_id']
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
      'selectedItemVariation': selectedItemVariation,
      'deliveryName': deliveryName,
      'distancePrice': distancePrice,
      'weightPrice': weightPrice,
      'initialPrice': initialPrice,
      'weight':weight,
      'delivery_type_id':delivery_type_id
    };
  }
}
