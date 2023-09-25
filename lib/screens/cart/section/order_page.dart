import 'package:e_commerce/screens/cart/section/payemnt_mode.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../models/cart.dart';
import '../../address/add_edit_address_screen.dart';
import '../../address/address_screen.dart';
import '../component/addresses_radio_button.dart';
import '../component/cart_item_list.dart';
import '../component/total_checkout.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {

  bool isAddressSelected = false;
  TextStyle styleTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.bold,
  );
  TextStyle styleOther = TextStyle(
      color: AppColors.primary,
      fontSize: 14
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          color: AppColors.primary,
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Checkout', style: TextStyle(color: Colors.black))
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: ListView(
          children: [
            Text(
              'Order List',
              style: styleTitle,
            ),
            for (var item in Cart.items)
              CheckoutCartItems(
                item_name: item.name,
                item_quantity: item.quantity.toString(),
                item_price: item.price.toString(),
              ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Shipping Fee',style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.greyDarker
            )),
            CircularProgressIndicator(strokeAlign: 0.4) // await to calculate the shipping fee
          ]),
            customDivider(),
            Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Order Total:'),
                Text('ETB ${Cart.getTotalPrice.toString()}', style: styleOther)
              ],
            ),
            SizedBox(height: 30),
            shipping(),
            customDivider(),
            RadioAddressButton(
              onAddressSelected: (value) {
                setState(() {
                  print(value);
                  isAddressSelected = value;
                });
              }
            )
          ],
        )

      ),
      bottomNavigationBar: TotalAndCheckout(
        label: 'Continue',
      press: (){
        if(isAddressSelected){
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const PaymentMode()));
        }
        else{
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please select an address')),
          );
        }
      },
      ),
    );
  }
  Widget customDivider(){
    return const Column(
    children: [
      SizedBox(height: 5),
      Divider(
          height: 2,
          thickness: 2
      ),
      SizedBox(height: 5),
    ],
    );
  }
  Widget shipping(){
      return Row(
     mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Shipping & Billing',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        TextButton(
            child: const Text('Add Address', style: TextStyle(
                color: AppColors.primary,
                fontSize: 14
            )),
            onPressed: (){
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AddEditAddressScreen()));
            }
        )
      ],
    );
  }
}
