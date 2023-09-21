import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/address/add_edit_address_screen.dart';
import 'package:e_commerce/screens/address/components/address_card.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

import '../../utils/screen_utils.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final user = User( //later get current user
    id: "1",
    firstName: "John",
    lastName: "Doe",
    addresses: [
      Address(
        id: 1,
        country: "United States",
        city: "New York",
        subCity: "Manhattan",
        woreda: "Midtown",
        other: "1234 Elm Street",
      ),
      Address(
        id: 2,
        country: "United States",
        city: "Los Angeles",
        subCity: "Downtown",
        woreda: "Main Street",
        other: "Apt 567",
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final double screenWidth = ScreenUtils.width(context);
    final double desiredItemWidth =
        ScreenUtils.isTablet(context) ? 380 : screenWidth - 20;
    final double desiredItemHeight = ScreenUtils.isTablet(context) ? 140 : 150;
    final int crossAxisCount = (screenWidth / desiredItemWidth).floor();
    final double childAspectRatio = desiredItemWidth / desiredItemHeight;

    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            "Your Addresses",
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
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AddEditAddressScreen(user: user),
                    ));
              },
              icon: const Icon(
                Icons.add,
                color: AppColors.primary,
              ),
            )
          ],
        ),
        body: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: childAspectRatio,
          ),
          itemCount: user.addresses?.length ?? 0,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.all(ScreenUtils.isTablet(context) ? 10 : 5),
              child: AddressCard(
                address: user.addresses![index],
                onTapEdit: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddEditAddressScreen(
                            user: user, address: user.addresses![index]),
                      ));
                },
                onTapRemove: () {
                  setState(() {
                    user.removeAddress(index);
                  });
                },
              ),
            );
          },
        ));
  }
}
