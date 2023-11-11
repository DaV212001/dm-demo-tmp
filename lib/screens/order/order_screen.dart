import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/order.dart';
import 'package:e_commerce/screens/order/sections/vertical_orders_list.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../models/my_orders.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  late Future<List<MyOrders>> orders;
  final PagingController<int, MyOrders> _pagingController =
      PagingController(firstPageKey: 1);

  Future<List<MyOrders>?> fetchData(int pageKey) async {
    try {
      final service = UserService();
      final data = await service.fetchOrders(pageKey);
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
        if(data != null && data.isNotEmpty){
          print(data);
          print("DAAAAAAAAAAAAAATTTTTTTTTTTTTTTTTAAAAAAAAAAAAAA");
          _pagingController.appendPage(data!, pageKey + 1);
        }else{
          print("NUUUUUUUUUUULLLLLLLLLLLLLLLLLL");
          print(data);
           // _pagingController.dispose();
           // _pagingController.appendLastPage(data!);

        }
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
          title: "orders".tr(),
          hasMainIcons: false,
        ),
        body: VerticalOrdersList(
          pagingController: _pagingController,
        )

    );
  }
}
