import 'package:e_commerce/screens/address/address_screen.dart';
import 'package:e_commerce/screens/auth/change_password_screen.dart';
import 'package:e_commerce/screens/order/order_screen.dart';
import 'package:e_commerce/screens/theme/theme_selector.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../models/language.dart';
import '../../auth/update_profile_screen.dart';
import '../../language/change_language_screen.dart';

class RouteList extends StatefulWidget {
  const RouteList({super.key});

  @override
  State<RouteList> createState() => _RouteListState();
}

class _RouteListState extends State<RouteList> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    String selectedLanguage = Language.getSelectedLanguage(context).name;
    final List<Map<String, dynamic>> itemList = [
      {
        "title": "change_profile".tr(),
        "leadingIcon": Icons.account_circle_sharp,
        "onTap": () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const UpdateProfileScreen()),
          );
        },
        "trailing":
            Icon(Icons.chevron_right_outlined, color: theme.colorScheme.primary)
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
        "trailing":
            Icon(Icons.chevron_right_outlined, color: theme.colorScheme.primary)
      },
      {
        "title": "change_language".tr(),
        "leadingIcon": Icons.account_balance_sharp,
        "onTap": () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => LanguageSelector()),
          );
        },
        "trailing": Text(selectedLanguage)
      },
      {
        "title": "change_theme".tr(),
        "leadingIcon": theme.brightness == Brightness.dark
            ? Icons.dark_mode_outlined
            : Icons.light_mode_outlined,
        "onTap": () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ThemeSelector()),
          );
        },
        "trailing": Text(theme.brightness == Brightness.dark
            ? "dark_theme".tr()
            : "light_theme".tr())
      },
      {
        "title": "my_orders".tr(),
        "leadingIcon": Icons.list_alt,
        "onTap": () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const OrderScreen()));
        },
        "trailing":
            Icon(Icons.chevron_right_outlined, color: theme.colorScheme.primary)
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
        "trailing":
            Icon(Icons.chevron_right_outlined, color: theme.colorScheme.primary)
      },
      {
        "title": "privacy_policy".tr(),
        "leadingIcon": Icons.privacy_tip,
        "onTap": () {},
        "trailing":
            Icon(Icons.chevron_right_outlined, color: theme.colorScheme.primary)
      },
      {
        "title": "about".tr(),
        "leadingIcon": Icons.info_rounded,
        "onTap": () {},
        "trailing":
            Icon(Icons.chevron_right_outlined, color: theme.colorScheme.primary)
      },
      {
        "title": "delete_account".tr(),
        "leadingIcon": Icons.delete,
        "onTap": () {},
        "trailing":
            Icon(Icons.chevron_right_outlined, color: theme.colorScheme.primary)
      },
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Container(
        decoration: BoxDecoration(
            color: theme.buttonTheme.colorScheme?.primaryContainer,
            borderRadius: BorderRadius.circular(15)),
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: itemList.length,
          itemBuilder: (context, index) {
            final item = itemList[index];
            return Column(
              children: [
                ListTile(
                    onTap: item["onTap"],
                    leading:
                        Icon(item["leadingIcon"], color: theme.primaryColor),
                    title: Text(item["title"]),
                    trailing: item["trailing"]),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: index != itemList.length - 1
                      ? Divider(
                          thickness: 3,
                          height: 3,
                        )
                      : SizedBox(),
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
