class DeliveryType {
  int id;
  String name;
  double distancePrice;
  double weightPrice;
  double initialPrice;
  DateTime? createdAt;
  DateTime? updatedAt;

  DeliveryType({
    required this.id,
    required this.name,
    required this.distancePrice,
    required this.weightPrice,
    required this.initialPrice,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DeliveryType.fromJson(Map<String, dynamic> json) {
    print(json["name"]);
    print(json["distance_price"]);
    print(json["weight_price"]);
    print(json["initial_price"]);
    print(json["created_at"]);
    print(json["updated_at"]);
    return DeliveryType(
      id: json["id"],
      name: json["name"],
      distancePrice: double.parse(json["distance_price"]),
      weightPrice: double.parse(json["weight_price"]),
      initialPrice: double.parse(json["initial_price"]),
      createdAt: json["created_at"],
      updatedAt: json["updated_at"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "distance_price": distancePrice,
        "weight_price": weightPrice,
        "initial_price": initialPrice,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
