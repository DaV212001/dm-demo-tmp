import 'package:e_commerce/utils/constants.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart';
import 'package:moment_dart/moment_dart.dart';

import '../utils/filled_data.dart';
import 'address.dart';
import 'language.dart';

class MyOrders {
  final int id;
  final String userId;
  final String itemVariationId;
  final String quantity;
  final String price;
  final String discountPrice;
  final String firstName;
  final String lastName;
  final String location;
  final String? locationId;
  final String latitude;
  final String longitude;
  final String orderStatusId;
  final String isDeleted;
  final String paymentReference;
  final String created_at;
  final OrderStatus status;
  final ItemVariation itemVariation;
  final Product? product;
  Address? address;
  final String timeDifference;
  DateTime date;
  Moment createdAt;

  MyOrders(
      {required this.id,
      required this.userId,
      required this.itemVariationId,
      required this.quantity,
      required this.price,
      required this.discountPrice,
      required this.firstName,
      required this.lastName,
      required this.location,
      this.locationId,
      required this.latitude,
      required this.longitude,
      required this.orderStatusId,
      required this.isDeleted,
      required this.paymentReference,
      required this.status,
      required this.created_at,
      required this.itemVariation,
      this.product,
      required this.address,
      required this.date,
      required this.timeDifference,
      required this.createdAt});

  factory MyOrders.fromJson(Map<String, dynamic> json) {
    Moment createdAtMoment = Moment.parse(json['created_at']);
    Moment now = Moment.now();
    print("The order created at moment $createdAtMoment");
    print("My local time $now");
    Duration duration = now.difference(createdAtMoment);
    int totalSeconds = duration.inSeconds;
    int day = duration.inDays;
    int hour = (duration.inHours % 24);
    int minute = (duration.inMinutes % 60);
    int second = (totalSeconds % 60);
    String time_differences;

    if (day > 0) {
      time_differences = '${day.toString()} ${tr('days')}';
    } else if (hour > 0) {
      time_differences = '${hour.toString()} ${tr('hour')}';
    } else if (minute > 0) {
      time_differences = '${minute.toString()} ${tr('minute')}';
    } else {
      time_differences = '${second.toString()} ${tr('second')}';
    }

    print(time_differences);
    return MyOrders(
      id: json['id'] ?? 0,
      userId: json['user_id'] ?? "0",
      itemVariationId: json['item_variation_id'] ?? "0",
      quantity: json['quantity'] ?? FilledData.quantity.toString(),
      price: json['price'] ?? FilledData.price.toString(),
      discountPrice: json['discount_price'] ?? FilledData.price2.toString(),
      firstName: json['first_name'] ?? "firstName",
      lastName: json['last_name'] ?? "lastName",
      location: json['location'] ?? "Ethiopia",
      address: json["location_id"] != null && json['latitude'] != null
          ? Address(
              latLng: LatLng(double.parse(json["longitude"] ?? "1"),
                  double.parse(json["latitude"] ?? "1")))
          : Address(
              specificAddress: json["location"] ?? "Ethiopia",
              type: Address.TEXT_ADDRESS,
            ),
      orderStatusId: json['order_status_id'] ?? "1",
      isDeleted: json['is_deleted'] ?? "false",
      latitude: json['latitude'] ?? "latitude",
      longitude: json['longitude'] ?? "longitude",
      paymentReference: json['payment_reference'] ?? "payment_reference",
      created_at: json['created_at'],
      status: json['status'] != null
          ? OrderStatus.fromJson(json['status'])
          : OrderStatus(
              name: "status",
              id: 1,
              createdAt: FilledData.date,
              isDeleted: FilledData.date,
              updatedAt: FilledData.date),
      itemVariation: ItemVariation.fromJson(json['item_variation']),
      product: Product.fromJson(json['item_variation']['product']),
      date: createdAtMoment,
      timeDifference: time_differences,
      createdAt: createdAtMoment,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'item_variation_id': itemVariationId,
      'quantity': quantity,
      'price': price,
      'discount_price': discountPrice,
      'first_name': firstName,
      'last_name': lastName,
      'location': location,
      'location_id': locationId,
      'latitude': latitude,
      'longitude': longitude,
      'order_status_id': orderStatusId,
      'is_deleted': isDeleted,
      'payment_reference': paymentReference,
      'status': status.toJson(),
      'item_variation': itemVariation.toJson(),
    };
  }
}

class OrderStatus {
  final int id;
  final String isDeleted;
  final String createdAt;
  final String updatedAt;
  final String name;

  OrderStatus({
    required this.id,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
  });

  factory OrderStatus.fromJson(Map<String, dynamic> json) {
    return OrderStatus(
      id: json['id'] ?? 0,
      isDeleted: json['is_deleted'] ?? "false",
      createdAt: json['created_at'] ?? FilledData.date,
      updatedAt: json['updated_at'] ?? FilledData.date,
      name: json['name'][[Language.getLocaleCode()]] ?? "pending".tr(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'is_deleted': isDeleted,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'name': name,
    };
  }
}

class Product {
  final int id;
  final String image;
  final String subSubCategoryId;
  final String isEssential;
  final String isDeleted;
  final String createdAt;
  final String updatedAt;
  final String name;
  final String description;

  Product({
    required this.id,
    required this.image,
    required this.subSubCategoryId,
    required this.isEssential,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    required this.description,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    String image = '';
    if (json['image'] == null) {
      image = FilledData.logo;
    } else {
      image = Constants.ImageAPI + json['image'];
    }
    return Product(
      id: json['id'] ?? 0,
      image: image,
      subSubCategoryId: json['sub_sub_category_id'] ?? "0",
      isEssential: json['is_essential'] ?? "false",
      isDeleted: json['is_deleted'] ?? "false",
      createdAt: json['created_at'] ?? FilledData.date,
      updatedAt: json['updated_at'] ?? FilledData.date,
      name: json['name'][Language.getLocaleCode()] ?? FilledData.orderName,
      description: json['description'][Language.getLocaleCode()] ??
          FilledData.description,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'sub_sub_category_id': subSubCategoryId,
      'is_essential': isEssential,
      'is_deleted': isDeleted,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'name': name,
      'description': description,
    };
  }
}

class ItemVariation {
  final int id;
  final String price;
  final String discountPrice;
  final String quantity;
  final String productId;
  final String isDeleted;
  final String createdAt;
  final String updatedAt;

  ItemVariation({
    required this.id,
    required this.price,
    required this.discountPrice,
    required this.quantity,
    required this.productId,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ItemVariation.fromJson(Map<String, dynamic> json) {
    // print("ItemVariation.fromJson");
    return ItemVariation(
      id: json['id'] ?? 0,
      price: json['price'] ?? FilledData.price,
      discountPrice: json['discount_price'] ?? FilledData.price.toString(),
      quantity: json['quantity'] ?? FilledData.quantity.toString(),
      productId: json['product_id'] ?? "0",
      isDeleted: json['is_deleted'] ?? "false",
      createdAt: json['created_at'] ?? FilledData.date,
      updatedAt: json['updated_at'] ?? FilledData.date,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'price': price,
      'discount_price': discountPrice,
      'quantity': quantity,
      'product_id': productId,
      'is_deleted': isDeleted,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
