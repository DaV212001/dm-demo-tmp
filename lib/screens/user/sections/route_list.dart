import 'package:e_commerce/screens/address/address_screen.dart';
import 'package:e_commerce/screens/auth/change_password_screen.dart';
import 'package:flutter/material.dart';

class RouteList extends StatelessWidget {
  const RouteList({super.key});

  @override
  Widget build(BuildContext context) {

    final List<Map<String, dynamic>> itemList = [
      {
        "title": "My orders",
        "leadingIcon": Icons.location_city,
        "onTap": () {},
      },
      {
        "title": "Addresses",
        "leadingIcon": Icons.location_city,
        "onTap": () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddressScreen()),
          );
        },
      },
      {
        "title": "Change Password",
        "leadingIcon": Icons.password,
        "onTap": () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ChangePassword()),
          );
        },
      },
      {
        "title": "Privacy Policy",
        "leadingIcon": Icons.privacy_tip,
        "onTap": () {},
      },
      {
        "title": "Delete your account",
        "leadingIcon": Icons.delete,
        "onTap": () {},
      },
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: itemList.length,
      itemBuilder: (context, index) {
        final item = itemList[index];
        return ListTile(
          onTap: item["onTap"],
          leading: Icon(item["leadingIcon"]),
          title: Text(item["title"]),
          trailing: const Icon(Icons.chevron_right_outlined),
        );
      },
    );
  }
}
