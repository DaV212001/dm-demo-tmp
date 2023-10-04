import 'package:e_commerce/screens/address/address_screen.dart';
import 'package:e_commerce/screens/auth/change_password_screen.dart';
import 'package:flutter/material.dart';

import '../../../models/language.dart';
import '../../../utils/app_colors.dart';
import '../../auth/update_profile_screen.dart';
import '../../language/change_language_screen.dart';
import '../../order/order_screen.dart';

class RouteList extends StatefulWidget {
  const RouteList({super.key});

  @override
  State<RouteList> createState() => _RouteListState();
}

class _RouteListState extends State<RouteList> {

  Language? _selectedLanguage;


  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> itemList = [
      {
        "title": "Change Profile",
        "leadingIcon": Icons.account_circle_sharp,
        "onTap": () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const UpdateProfileScreen()),
          );
        },
        "trailing": Icon(Icons.chevron_right_outlined, color: AppColors.primary)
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
        "trailing": Icon(Icons.chevron_right_outlined, color: AppColors.primary)
      },
      {
        "title": "Change Language",
        "leadingIcon": Icons.account_balance_sharp,
        "onTap": () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => LanguageSelector(
              onLanguageChanged: (language) {

                setState(() {
                  _selectedLanguage = language;
                  Language.selectedLanguage = language!;
                });
              },
              currentLanguage: Language.selectedLanguage,
                selectedLanguageCode: Language.selectedLanguage.code
            )),
          );
        },
        "trailing": Text(Language.selectedLanguage.name)
      },
      {
        "title": "My orders",
        "leadingIcon": Icons.list_alt,
        "onTap": () {Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const OrderScreen()));
        },
        "trailing": Icon(Icons.chevron_right_outlined, color: AppColors.primary)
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
        "trailing": Icon(Icons.chevron_right_outlined, color: AppColors.primary)
      },
      {
        "title": "Privacy Policy",
        "leadingIcon": Icons.privacy_tip,
        "onTap": () {},
        "trailing": Icon(Icons.chevron_right_outlined, color: AppColors.primary)
      },
      {
        "title": "About",
        "leadingIcon": Icons.info_rounded,
        "onTap": () {},
        "trailing": Icon(Icons.chevron_right_outlined, color: AppColors.primary)
      },
      {
        "title": "Delete your account",
        "leadingIcon": Icons.delete,
        "onTap": () {},
        "trailing": Icon(Icons.chevron_right_outlined, color: AppColors.primary)
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Container(
        decoration: BoxDecoration(
            color: AppColors.lightPrimary,
            borderRadius: BorderRadius.circular(20)
        ),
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
                  leading: Icon(item["leadingIcon"], color: AppColors.primary),
                  title: Text(item["title"]),
                  trailing: item["trailing"]
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: index!=itemList.length-1?Divider(
                    thickness: 3,
                    height: 3,
                  ):SizedBox(),
                )
              ],
            );
          },
        ),
      ),
    );
  }
}

