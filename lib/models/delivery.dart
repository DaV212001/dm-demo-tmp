import 'delivery_type.dart';

class Delivery {
  int id;
  String productId;
  String deliveryTypeId;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic isDeleted;
  DeliveryType deliveryType;

  Delivery({
    required this.id,
    required this.productId,
    required this.deliveryTypeId,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.deliveryType,
  });

  factory Delivery.fromJson(Map<String, dynamic> json) {
    print(json["id"]);
    print(json["delivery_type_id"]);
    print(json["product_id"]);
    return Delivery(
      id: json["id"],
      productId: json["product_id"],
      deliveryTypeId: json["delivery_type_id"],
      createdAt: json["created_at"],
      updatedAt: json["updated_at"],
      isDeleted: json["is_deleted"],
      deliveryType: DeliveryType.fromJson(json["delivery_type"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "product_id": productId,
        "delivery_type_id": deliveryTypeId,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "is_deleted": isDeleted,
        "delivery_type": deliveryType.toJson(),
      };
}
