import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/address/add_address_screen.dart';
import 'package:e_commerce/screens/address/components/address_card.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  List<Address> addresses = [
    Address(
        country: "Ethiopia",
        city: "Addis Ababa",
        subCity: "Nifas Silk",
        woreda: "02"),
    Address(
        country: "Ethiopia",
        city: "Addis Ababa",
        subCity: "Kolfe",
        woreda: "01",
        other: "around the turn about"),
    Address(
        country: "Ethiopia",
        city: "Hawasa",
        subCity: "hyke",
        woreda: "woreda 02"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            "Your Address",
            style: TextStyle(color: AppColors.primary),
          ),
          leading: BackButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            color: AppColors.primary,
          ),
          actions: [
           IconButton(
             onPressed: (){
               Navigator.push(
                   context,
                   MaterialPageRoute(
                     builder: (context) =>
                         const AddAddressScreen(),
                   ));
             },
             icon: const Icon(
               Icons.add,
               color: AppColors.primary,
             ),
           )
          ],
      ),
      body: SingleChildScrollView(
        child: SafeArea(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: addresses.length,
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: AddressCard(
                      address: addresses[index],
                    ));
              },
            )),
      ),
    );
  }
}
