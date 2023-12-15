import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/utils/constants.dart';
import 'package:e_commerce/utils/filled_data.dart';

class WalletTransaction {
  int id;
  double amount;
  String bankName;
  String bankImage;
  DateTime createdAt;

  WalletTransaction(
      {required this.id,
      required this.amount,
      required this.bankImage,
      required this.bankName,
      required this.createdAt});

  factory WalletTransaction.fromJson(Map<String, dynamic> json) {
    print(json["id"]);
    print(json);
    return WalletTransaction(
        id: json['id'],
        amount: double.parse(json['amount'].toString()),
        bankName: json['bank'] != null
            ? json['bank']['name_${Language.getLocaleCode()}'] ??
                json['bank']['name_en'].toString()
            : FilledData.bankName,
        bankImage: json['bank'] != null
            ? Constants.ImageAPI + json['bank']["image"].toString()
            : "",
        createdAt: DateTime.parse(json['created_at'] ?? FilledData.date));
  }
}
