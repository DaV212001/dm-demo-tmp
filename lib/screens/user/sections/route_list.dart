import 'dart:io';

import 'package:e_commerce/components/svg_icon.dart';
import 'package:e_commerce/generated/assets.dart';
import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/address/address_screen.dart';
import 'package:e_commerce/screens/auth/change_password_screen.dart';
import 'package:e_commerce/screens/auth/update_profile_screen.dart';
import 'package:e_commerce/screens/language/change_language_screen.dart';
import 'package:e_commerce/screens/legal_documentations/about_screen.dart';
import 'package:e_commerce/screens/legal_documentations/faq_screen.dart';
import 'package:e_commerce/screens/legal_documentations/privacy_policy_screen.dart';
import 'package:e_commerce/screens/legal_documentations/terms_and_conditions_screen.dart';
import 'package:e_commerce/screens/order/order_screen.dart';
import 'package:e_commerce/screens/wallet/wallet_screen.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

import '../../wallet/make_deposit.dart';

class RouteList extends StatefulWidget {
  final User user;
  final Function() refresh;

  const RouteList({super.key, required this.user, required this.refresh});

  @override
  State<RouteList> createState() => _RouteListState();
}

class _RouteListState extends State<RouteList> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    String selectedLanguage = Language.getSelectedLanguage(context).name;
    Icon arrowIcon = Icon(Icons.chevron_right_outlined,
        color: theme.colorScheme.primary, size: 25.sp);
    final bool isTablet = ScreenUtils.isTablet(context);
    final List<Map<String, dynamic>> itemList = [
      {
        "title": "change_profile".tr(),
        "leadingIcon": Icons.account_circle_outlined,
        "onTap": () {
          pushNewScreen(
            context,
            screen: UpdateProfileScreen(
              user: widget.user,
              refresh: widget.refresh,
            ),
            withNavBar: false,
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        },
        "trailing": arrowIcon,
        "special_icon": SvgIcon(
          image: Assets.iconsEditProfile,
          color: theme.colorScheme.primary,
          size: 25.sp,
        )
      },
      {
        "title": "change_password".tr(),
        "leadingIcon": Icons.password,
        "onTap": () {
          pushNewScreen(
            context,
            screen: ChangePassword(),
            withNavBar: false,
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        },
        "trailing": arrowIcon
      },
      {
        "title": "change_language".tr(),
        "leadingIcon": Icons.language,
        "onTap": () {
          pushNewScreen(
            context,
            screen: LanguageSelector(),
            withNavBar: false,
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        },
        "trailing": Text(
          selectedLanguage,
          style: TextStyle(fontSize: 13.sp),
        ),
        "special_icon": SvgIcon(
          image: Assets.iconsLanguage,
          color: theme.colorScheme.primary,
          size: 25.sp,
        )
      },
      {
        "title": "deposit".tr(),
        "leadingIcon": Icons.info_outline_rounded,
        "onTap": () {
          pushNewScreen(
            context,
            screen: MakeDeposit(),
            withNavBar: false,
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        },
        "trailing": arrowIcon
      },
      {
        "title": "My wallet",
        "leadingIcon": Icons.wallet_outlined,
        "onTap": () {
          pushNewScreen(
            context,
            screen: WalletScreen(),
            withNavBar: false,
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        },
        "trailing": arrowIcon
      },
      {
        "title": "my_orders".tr(),
        "leadingIcon": Icons.checklist,
        "onTap": () {
          pushNewScreen(
            context,
            screen: const OrderScreen(),
            withNavBar: false,
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        },
        "trailing": arrowIcon,
        "special_icon": SvgIcon(
          image: Assets.iconsOrders,
          color: theme.colorScheme.primary,
          size: 25.sp,
        )
      },
      {
        "title": "addresses".tr(),
        "leadingIcon": Icons.location_on_outlined,
        "onTap": () {
          pushNewScreenWithRouteSettings(
            context,
            settings: RouteSettings(name: '/address'),
            screen: const AddressScreen(),
            withNavBar: false,
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        },
        "trailing": arrowIcon,
        "special_icon": SvgIcon(
          image: Assets.iconsAddress,
          color: theme.colorScheme.primary,
          size: 25.sp,
        )
      },
      {
        "title": "privacy_policy".tr(),
        "leadingIcon": Icons.privacy_tip_outlined,
        "onTap": () {
          pushNewScreen(
            context,
            screen: PrivacyPolicyScreen(),
            withNavBar: false,
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        },
        "trailing": arrowIcon
      },
      {
        "title": "faq".tr(),
        "leadingIcon": Icons.question_mark,
        "onTap": () {
          pushNewScreen(
            context,
            screen: FAQScreen(),
            withNavBar: false,
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        },
        "trailing": arrowIcon
      },
      {
        "title": "terms_and_conditions".tr(),
        "leadingIcon": Icons.error,
        "onTap": () {
          pushNewScreen(
            context,
            screen: TermsAndConditionScreen(),
            withNavBar: false,
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        },
        "trailing": arrowIcon
      },
      {
        "title": "about".tr(),
        "leadingIcon": Icons.info_outline_rounded,
        "onTap": () {
          pushNewScreen(
            context,
            screen: AboutScreen(),
            withNavBar: false,
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        },
        "trailing": arrowIcon
      }
    ];
    if (!Platform.isAndroid) {
      itemList.add({
        "title": "delete_account".tr(),
        "leadingIcon": Icons.delete_outline,
        "onTap": () {},
        "trailing": arrowIcon
      });
    }
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isTablet ? 20.w : 12.w),
      child: Container(
        decoration: BoxDecoration(
            color: theme.buttonTheme.colorScheme?.primaryContainer,
            borderRadius: BorderRadius.circular(10.r)),
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: itemList.length,
          itemBuilder: (context, index) {
            final item = itemList[index];
            final specialIcon = item["special_icon"];
            return SizedBox(
              height: 60.h,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Flexible(
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(
                          vertical: isTablet ? 10.h : 0, horizontal: 16.w),
                      onTap: item["onTap"],
                      leading: specialIcon != null
                          ? specialIcon
                          : Icon(
                              item["leadingIcon"],
                              color: theme.primaryColor,
                              size: 25.sp,
                            ),
                      title: Text(item["title"],
                          style: TextStyle(fontSize: isTablet ? 13.sp : 16.sp)),
                      trailing: item["trailing"],
                    ),
                  ),
                  Divider(
                    thickness: 1,
                    height: 1,
                    color: index != itemList.length - 1
                        ? theme.dividerColor
                        : Colors.transparent,
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
