import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CartCard extends StatefulWidget {
  final String title;
  final String thumbnailUrl;
  final int quantity;
  final String price;
  final VoidCallback delete;
  final VoidCallback increment;
  final VoidCallback decrement;

  const CartCard({
    Key? key,
    required this.title,
    required this.thumbnailUrl,
    required this.quantity,
    required this.price,
    required this.delete,
    required this.increment,
    required this.decrement
  }) : super(key: key);

  @override
  State<CartCard> createState() => _CartCardState();
}

class _CartCardState extends State<CartCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 5),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: widget.delete,
              ),
              Container(
                height: 50,
                child:widget.thumbnailUrl==null?CircularProgressIndicator(): Image.network(
                    widget.thumbnailUrl,
                    fit: BoxFit.fill,
                    height: 90,
                    width: 70,
                ) ,
              ),
              SizedBox(width: 5),

              Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: TextStyle(fontSize: 15,
                          fontWeight: FontWeight.w500,
                        color: AppColors.primary
                        ),

                      ),
                      Text(widget.price.toString())
                    ],
                  )
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: widget.decrement
                      ),
                      Text(widget.quantity.toString()),
                      IconButton.filled(
                        icon: const Icon(Icons.add),
                        onPressed: widget.increment,
                          color: AppColors.primary

                      )
                    ],
                  )
                ],
              )
            ],
          ),
        ),
    );
  }
}

