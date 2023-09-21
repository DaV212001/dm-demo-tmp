import 'package:flutter/material.dart';

import '../../models/cart.dart';
import 'component/cart_card.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: Cart.items.length,
        itemBuilder: (context, index) {
          return CartCard(
              title: Cart.items[index].name,
              thumbnailUrl: Cart.items[index].thumbnailUrl,
              quantity: Cart.items[index].quantity,
              delete: () {
                setState(() {
                  Cart.items.remove(Cart.items[index]);
                  Cart.updateItemCount();
                });
              },
            decrement: () {
              setState(() {
                Cart.items[index].quantity--;
                Cart.updateItemCount();
              });
            },
            increment: () {
              setState(() {
                Cart.items[index].quantity++;
                Cart.updateItemCount();
              });
            }
            );
        },
      ),
      bottomNavigationBar: BottomAppBar(
        child: Container(
          height: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total: ${Cart.getTotalPrice.toString()}'),
              ElevatedButton(
                onPressed: () {
                  // TODO: Implement checkout functionality=
                },
                child: const Text('Checkout'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}