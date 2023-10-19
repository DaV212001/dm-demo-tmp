import 'package:e_commerce/components/order/order_card.dart';
import 'package:e_commerce/generated/assets.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/order/order_description_screen.dart';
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
        picture: Assets.imagesLaptop,
        itemName: "Iphone X",
        price: 15000,
        date:  DateTime(2023, 12, 9),
        quantity: 1,
        address: Address(
            type: Address.TEXT_ADDRESS,
            country: "Ethiopia",
            city: "Addis Ababa",
            subCity: "N/S/L/K/K",
            woreda: "02",
            id: 1,
            other: "Mexico"),
        status: Order.StatusShipped),
    Order(
        picture: Assets.imagesLaptop,
        itemName: "Shoe",
        price: 1000,
        date:  DateTime(2023, 3, 22),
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
        picture: Assets.imagesLaptop,
        itemName: "T-shirt",
        price: 5000,
        date:  DateTime(2023, 2, 2),
        quantity: 4,
        address: Address(
            type: Address.TEXT_ADDRESS,
            country: "Ethiopia",
            city: "Addis Ababa",
            subCity: "B/K/K",
            woreda: "01",
            id: 1,
            other: "Bole"),
        status: Order.StatusDelivered),
    Order(
        picture: Assets.imagesLaptop,
        itemName: "Women's Top",
        price: 4000,
        date:  DateTime(2023, 9, 2),
        quantity: 7,
        address: Address(
            type: Address.TEXT_ADDRESS,
            country: "Ethiopia",
            city: "Addis Ababa",
            subCity: "N/S/L/K/K",
            woreda: "05",
            id: 1,
            other: "Lafto"),
    status: Order.StatusDelivered
    )
  ];

  @override
  Widget build(BuildContext context) {//Later add error screen like empty cart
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
          itemCount: orders.length,
          itemBuilder: (context, index) {
            return OrderCard(
                order: orders[index],
                onPress: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              OrderDescriptionScreen(order: orders[index])));
                });
          },
        ));
  }
}
