import 'package:e_commerce/models/order.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class OrderCard extends StatefulWidget {
  final Order order;
  final VoidCallback onPress;

  OrderCard({
    super.key,
    required this.order,
    required this.onPress,
  });

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(left: 30, right: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child:
                Text(DateFormat('yyyy-MM-dd HH:mm').format(widget.order.date)),
          ),
          Card(
            elevation: 3,
            child: InkWell(
              onTap: widget.onPress,
              child: Container(
                padding: EdgeInsets.all(10),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            widget.order.itemName,
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "ETB${widget.order.price}",
                            style: TextStyle(
                                fontSize: 12, color: theme.colorScheme.primary),
                          ),
                          SizedBox(height: 10),
                          status(context)
                        ],
                      )),
                      Center(
                        child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5)),
                            child: Image.asset(
                              widget.order.picture,
                              fit: BoxFit.fill,
                              height: 100,
                              width: 110,
                            )),
                      )
                    ]),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget status(BuildContext context) {
    ThemeData theme = Theme.of(context);
    if (widget.order.status == Order.StatusDelivered) {
      return Container(
        padding: EdgeInsets.all(5),
        child: Text("Delivered", style: TextStyle(color: Colors.white)),
        decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            borderRadius: BorderRadius.circular(10)),
      );
    } else if (widget.order.status == Order.StatusShipped) {
      return Container(
        padding: EdgeInsets.all(5),
        child: Text("In Travel"),
        decoration: BoxDecoration(
            color: theme.cardColor, borderRadius: BorderRadius.circular(5)),
      );
    } else if (widget.order.status == Order.StatusProcessing) {
      return Container(
        padding: EdgeInsets.all(5),
        child: Text("In Warehouse"),
        decoration: BoxDecoration(
            color: theme.cardColor, borderRadius: BorderRadius.circular(5)),
      );
    } else {
      return Container(
        padding: EdgeInsets.all(5),
        child: Text("Unknown"),
        decoration: BoxDecoration(
            color: theme.cardColor, borderRadius: BorderRadius.circular(5)),
      );
    }
  }
}
