import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/order/order_card.dart';
import 'package:e_commerce/models/order.dart';
import 'package:e_commerce/screens/order/sections/vertical_orders_list.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../components/error_card.dart';
import '../../components/loading.dart';
import '../../models/my_orders.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  late Future<List<MyOrders>> orders;
  Future? _future;
  // final PagingController<int, MyOrders> _pagingController =
  //     PagingController(firstPageKey: 1);
  @override
  void initState() {
    print("fetch order");
    orders = fetchData();
    // _pagingController.addPageRequestListener((pageKey) {
    //   fetchData(pageKey).then((data) {
    //     _pagingController.appendPage(data!, pageKey + 1);
    //     // if(data != null && data.isNotEmpty){
    //     //   print(data);
    //     //   print("DAAAAAAAAAAAAAATTTTTTTTTTTTTTTTTAAAAAAAAAAAAAA");
    //     //
    //     // }else{
    //     //   print("NUUUUUUUUUUULLLLLLLLLLLLLLLLLL");
    //     //   print(data);
    //     //    // _pagingController.dispose();
    //     //    // _pagingController.appendLastPage(data!);
    //     //
    //     // }
    //   }).catchError((error) {
    //     _pagingController.error = error;
    //   });
    // });
    super.initState();
  }
  Future<List<MyOrders>> fetchData() async {
    try {

      final service = UserService();
      print("fetchOrders");
      final data =await service.fetchOrders();
      print("7");
      return data;
    } catch (error) {
      print('Error in MyOrders: $error');
      rethrow;
    }
  }



  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //       appBar: MainAppBar(
  //         title: "orders".tr(),
  //         hasMainIcons: false,
  //       ),
  //       body: VerticalOrdersList(
  //         pagingController: _pagingController,
  //       )
  //
  //   );
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBar(
        title: "orders".tr(),
        hasMainIcons: false,
        hasSearchField: false,
      ),
      body: FutureBuilder<List<MyOrders>>(
        future: orders,
        builder: (context, AsyncSnapshot<dynamic> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Loading();
          }
          if (snapshot.hasError) {
            return Center(
                child: ErrorCard(
                  errorType: snapshot.error.toString(),
                  refresh: () {
                    setState(() {
                      orders = fetchData();
                    });
                  },
                ));
          }
          return buildItemScreenBody(snapshot.data as List<MyOrders>);
        },
      ),
    );
  }
  Widget buildItemScreenBody(List<MyOrders> order){
    return ListView.builder(
      physics: BouncingScrollPhysics(),
      shrinkWrap: true,
      itemCount: order?.length,
      itemBuilder: (context, index) {
        var ord = order![index];
      return OrderCard(order: ord);
    });
  }
}
