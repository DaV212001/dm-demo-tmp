import 'package:flutter/material.dart';

class CartCard extends StatefulWidget {
  final String title;
  final String thumbnailUrl;
  final int quantity;
  final VoidCallback delete;
  final VoidCallback increment;
  final VoidCallback decrement;

  const CartCard({
    Key? key,
    required this.title,
    required this.thumbnailUrl,
    required this.quantity,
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
      elevation: 2,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: widget.delete,
            ),
            Container(
              child:widget.thumbnailUrl==null?CircularProgressIndicator(): Image.network(
                  widget.thumbnailUrl,
                  fit: BoxFit.fill,
                  height: 50,
                  width: 70
              ) ,
            ),

                Expanded(
                    child: Text(
                      widget.title,
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
                        IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: widget.increment
                        ),
                      ],
                    )
                  ],
                )
          ],
        ),
    );
  }
}

