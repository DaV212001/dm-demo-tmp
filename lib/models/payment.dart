import 'package:e_commerce/utils/constants.dart';

class Payment {
  final int id;
  final bool? isActive;
  final String image;
  final String name;

  Payment({
    required this.id,
    required this.isActive,
    required this.image,
    required this.name,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['id'] ?? -1,
      isActive: json['is_active'] != null ? json['is_active'] == 1 : false,
      image: Constants.ImageAPI + json['image'].toString(),
      name: json['name']['en'] ?? 'Payment Unavailable',
    );
  }
}