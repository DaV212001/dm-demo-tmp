
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:flutter/material.dart';

import '../../../models/order.dart';

class OrderDescription extends StatefulWidget {
  final Order? order;
  OrderDescription({super.key, required this.order});

  @override
  State<OrderDescription> createState() => _OrderDescriptionState();
}

class _OrderDescriptionState extends State<OrderDescription> {


  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> orderList = [
      {
        "title": "Name",
        "leadingIcon": Icons.category,
        "trailing": widget.order!.itemName
      },
      {
        "title": "Quantity",
        "leadingIcon": Icons.balance_sharp,
        "trailing": widget.order!.quantity.toString()
      },
      {
        "title": "Price",
        "leadingIcon": Icons.money,
        "trailing": "ETB${widget.order!.price.toString()}"
      },
      {
        "title": "Ordered date",
        "leadingIcon": Icons.calendar_month,
        "trailing": widget.order!.date
      },
      {
        "title": "Delivery",
        "leadingIcon": widget.order!.delivered?Icons.check_circle_outline:Icons.delivery_dining_outlined,
        "trailing": widget.order!.delivered? "Delivered":"In travel"
      },
      {
        "title": "Destination",
        "leadingIcon": Icons.location_on,
        "trailing": widget.order!.address.country
      },
      {
        "title": "",
        "trailing": widget.order!.address.city
      },
      {
        "title": "",
        "trailing": widget.order!.address.subCity
      },
      {
        "title": "",
        "trailing": widget.order!.address.other
      }
    ];
    ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: MainAppBar(
        color: theme.colorScheme.primaryContainer,
        title: "My Order",// TODO Localisation
        hasMainIcons: false,
      ),
      body: SingleChildScrollView(
           scrollDirection: Axis.vertical,
            child: Column(
            children: [
            Row(
                children: [
                Expanded(child: Container(
                decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40)
                )
                ),
                child: Center(
                child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                "assets/images/laptop.png",
                fit: BoxFit.fill,
                height: 200,
                width: 200,
                ),
                )
                ),
                ))
                ],
                ),
              Padding(
                padding: const EdgeInsets.only(top: 10, left: 10,right: 10),
                child: ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: orderList.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final order = orderList[index];
                      return ListTile(
                        title: Text(order["title"]),
                        leading: Icon(order["leadingIcon"]),
                        trailing:  Text(order["trailing"])
                      );
                    }),
              )

            ]
            )
        )
    );
  }
}