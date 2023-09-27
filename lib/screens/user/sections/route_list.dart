import 'package:e_commerce/screens/address/address_screen.dart';
import 'package:e_commerce/screens/auth/change_password_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class RouteList extends StatelessWidget {
  const RouteList({super.key});

  @override
  Widget build(BuildContext context) {

    final List<Map<String, dynamic>> itemList = [
      {
        "title": "my_orders".tr(),
        "leadingIcon": Icons.location_city,
        "onTap": () {},
      },
      {
        "title": "addresses".tr(),
        "leadingIcon": Icons.location_city,
        "onTap": () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddressScreen()),
          );
        },
      },
      {
        "title": "change_password".tr(),
        "leadingIcon": Icons.password,
        "onTap": () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ChangePassword()),
          );
        },
      },
      {
        "title": "privacy_policy".tr(),
        "leadingIcon": Icons.privacy_tip,
        "onTap": () {},
      },
      {
        "title": "delete_your_account".tr(),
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
