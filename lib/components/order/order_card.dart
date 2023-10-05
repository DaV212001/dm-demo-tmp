import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/screen_utils.dart';

class OrderCard extends StatefulWidget {
  final String pictureUrl;
  final String itemName;
  final String price;
  final String date;
  final bool delivered;
  final VoidCallback onPress;
  OrderCard({super.key,required this.pictureUrl, required this.date,required this.itemName,
    required this.onPress, required this.price, required this.delivered});

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30, right: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 10),
            child: Text(widget.date),
          ),
          Card(
              elevation: 3,
              child:
              InkWell(
                onTap: widget.onPress,
                child: Container(
                  padding: EdgeInsets.only(left: 10,right: 10),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(widget.itemName, style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),),
                                SizedBox(height: 5),
                                Text("ETB${widget.price}", style: TextStyle(fontSize: 12, color: AppColors.primary),),
                                SizedBox(height: 10),
                                Visibility(
                                  visible: widget.delivered,
                                  child: Container(
                                    padding: EdgeInsets.all(5),
                                    child: Text("Delivered",style: TextStyle(color:Colors.white)),
                                    decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.circular(10)
                                    ),
                                  ),
                                  replacement: Container(
                                    padding: EdgeInsets.all(5),
                                    child: Text("In Travel"),
                                    decoration: BoxDecoration(
                                        color: AppColors.card,
                                        borderRadius: BorderRadius.circular(5)
                                    ),
                                  ),
                                )
                              ],
                            )
                        ),
                        Center(
                          child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5)
                              ),
                              child: Image.asset(
                                widget.pictureUrl,
                                fit: BoxFit.fill,
                                height: 100,
                                width: 110,
                              )
                          ),
                        )
                      ]
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}