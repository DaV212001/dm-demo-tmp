import 'package:e_commerce/utils/constants.dart';

class Payment {
  final int id;
  final bool? isActive;
  final String image;
  final String name;
  final String? accountNo;
  final String? accountHolderName;

  Payment({
    required this.id,
    required this.isActive,
    required this.image,
    required this.name,
    this.accountNo,
    this.accountHolderName,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['id'] ?? -1,
      isActive: json['is_active'] != null ? json['is_active'] == 1 : false,
      image: Constants.ImageAPI + json['image'].toString(),
      name: json['name']['en'] ?? 'Payment Unavailable',
      accountHolderName: json['account_holder_name'].toString(),
      accountNo:json['account_number'].toString(),
    );
  }
}
