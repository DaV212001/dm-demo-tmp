import 'package:e_commerce/components/order/order_card.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/order/sections/order_description.dart';
import 'package:flutter/material.dart';
import '../../components/main_app_bar.dart';
import '../../models/order.dart';
import '../../utils/screen_utils.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  //TODO integrate using Order data model class once the api done
  List<Order> orders = [
    Order(
        pictureUrl: "",
        delivered: true,
        itemName: "Iphone X",
        price: 15000,
        date: "9-3-2023",
        quantity: 1,
        address: Address(
            type: Address.TEXT_ADDRESS,
            country: "Ethiopia",
            city: "Addis Ababa",
            subCity: "N/S/L/K/K",
            woreda: "02",
            id: 1,
            other: "Mexico")),
    Order(
        pictureUrl: "",
        delivered: false,
        itemName: "Shoe",
        price: 1000,
        date: "4-3-2023",
        quantity: 2,
        address: Address(
            type: Address.TEXT_ADDRESS,
            country: "Ethiopia",
            city: "Addis Ababa",
            subCity: "N/S/L/K/K",
            woreda: "03",
            id: 1,
            other: "Lebu")),
    Order(
        pictureUrl: "",
        delivered: false,
        itemName: "T-shirt",
        price: 5000,
        date: "12-1-2023",
        quantity: 4,
        address: Address(
            type: Address.TEXT_ADDRESS,
            country: "Ethiopia",
            city: "Addis Ababa",
            subCity: "B/K/K",
            woreda: "01",
            id: 1,
            other: "Bole")),
    Order(
        pictureUrl: "",
        delivered: true,
        itemName: "Women's Top",
        price: 4000,
        date: "9-2-2023",
        quantity: 7,
        address: Address(
            type: Address.TEXT_ADDRESS,
            country: "Ethiopia",
            city: "Addis Ababa",
            subCity: "N/S/L/K/K",
            woreda: "05",
            id: 1,
            other: "Lafto"))
  ];

  @override
  Widget build(BuildContext context) {
    final double screenWidth = ScreenUtils.width(context);
    final double desiredItemWidth =
        ScreenUtils.isTablet(context) ? 380 : screenWidth - 20;
    final double desiredItemHeight = ScreenUtils.isTablet(context) ? 140 : 150;
    final int crossAxisCount = (screenWidth / desiredItemWidth).floor();
    final double childAspectRatio = desiredItemWidth / desiredItemHeight;

    return Scaffold(
        appBar: MainAppBar(
          title: "Orders", // TODO Localisation
          hasMainIcons: false,
        ),
        body: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: childAspectRatio,
          ),
          itemCount: orders.length ?? 0,
          itemBuilder: (context, index) {
            return OrderCard(
                date: orders[index].date,
                pictureUrl: "assets/images/laptop.png",
                itemName: orders[index].itemName,
                price: orders[index].price.toString(),
                delivered: orders[index].delivered,
                onPress: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              OrderDescription(order: orders[index])));
                });
          },
        ));
  }
}
