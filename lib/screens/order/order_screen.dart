import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/order.dart';
import 'package:e_commerce/screens/order/sections/vertical_orders_list.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  late Future<List<Order>> orders;
  final PagingController<int, Order> _pagingController =
      PagingController(firstPageKey: 1);

  Future<List<Order>> fetchData(int pageKey) async {
    try {
      final service = UserService();
      final data = await service.fetchOrders(pageKey);
      print("Order Data ${data[0]}");
      print("Order item_variation_id ${data[0].item_variation_id}");
      print("Order quantity ${data[0].quantity}");
      print("Order country ${data[0].address!.country}");
      print("Order city ${data[0].address!.city}");
      print("Order subCity ${data[0].address!.subCity}");
      return data;
    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }

  @override
  void initState() {
    print("fetch order");
    _pagingController.addPageRequestListener((pageKey) {
      fetchData(pageKey).then((data) {
        _pagingController.appendPage(data, pageKey + 1);
      }).catchError((error) {
        _pagingController.error = error;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MainAppBar(
          title: "Orders", // TODO Localisation
          hasMainIcons: false,
        ),
        body: VerticalOrdersList(
          pagingController: _pagingController,
        ));
  }
}
