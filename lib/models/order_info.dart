import 'package:e_commerce/models/my_orders.dart';
import 'package:moment_dart/moment_dart.dart';

class OrderInfo {
  String amount;
  String status;
  String reference;
  List<MyOrders>? items;
  String? time;
  Moment? createdAt;
  String? itemDescription;

  OrderInfo(
      {required this.amount,
      required this.status,
      required this.reference,
      this.items,
      this.time,
      this.createdAt,
      this.itemDescription});

  factory OrderInfo.fromJsonGroup(List<dynamic> json) {
    Moment createdAtMoment = Moment.parse(json[0]["created_at"]);
    String timeDifference = getTimeDifference(createdAtMoment);
    List<MyOrders> myOrdersList = List<MyOrders>.from(
        json.map<MyOrders>((orderJson) => MyOrders.fromJson(orderJson)));
    return OrderInfo(
        amount: getTotalPrice(myOrdersList).toString(),
        status: json[0]['payment_status'] ?? "",
        reference: json[0]['payment_reference'] ?? "",
        items: myOrdersList,
        time: timeDifference,
        createdAt: createdAtMoment,

    );
  }

  static double getTotalPrice(List<MyOrders> myOrdersList) {
    double totalPrice = 0.0;
    for (MyOrders order in myOrdersList) {
      double price = double.tryParse(order.discountPrice) ??
          double.tryParse(order.price) ??
          0.0;
      totalPrice += price * (double.tryParse(order.quantity) ?? 1);
    }
    return totalPrice;
  }

  static String getTimeDifference(Moment createdAtMoment) {
    Moment now = Moment.now();
    Duration duration = now.difference(createdAtMoment);
    int totalSeconds = duration.inSeconds;
    int day = duration.inDays;
    int hour = (duration.inHours % 24);
    int minute = (duration.inMinutes % 60);
    int second = (totalSeconds % 60);
    String timeDifference;
    if (day > 0) {
      timeDifference = '${day.toString()} days';
    } else if (hour > 0) {
      timeDifference = '${hour.toString()} hours';
    } else if (minute > 0) {
      timeDifference = '${minute.toString()} minutes';
    } else {
      timeDifference = '${second.toString()} seconds';
    }
    return timeDifference;
  }

  @override
  String toString() {
    return 'OrderInfo{amount: $amount, status: $status, reference: $reference, '
        'items: ${items?.map((order) => order.toString()).toList()}, '
        'time: $time, created_at: $createdAt}';
  }
}
