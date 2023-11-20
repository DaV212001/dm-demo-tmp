import 'package:e_commerce/components/checkout/addresses_radio_button.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/address/add_edit_address_screen.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

class AddressStep extends StatefulWidget {
  final List<Address> addresses;
  final Function(Address) updateAddress;

  const AddressStep(
      {super.key, required this.updateAddress, required this.addresses});

  @override
  State<AddressStep> createState() => _AddressStepState();
}

class _AddressStepState extends State<AddressStep> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          AddressRadioButton(
            addresses: widget.addresses,
            onAddressSelected: (value) {},
            addressSelected: (value) {
              widget.updateAddress(value);
            },
          ),
          Divider(
            thickness: 1,
            height: 1,
            color: Colors.grey,
          ),
          shipping(),
        ],
      ),
    );
  }

  Widget shipping() {
    ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'shipping_billing'.tr(),
          style: TextStyle(
            fontSize: isTablet ? 12.sp : 15.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        TextButton(
            child: Text("add_address".tr(),
                style: TextStyle(
                    color: theme.primaryColor,
                    fontSize: isTablet ? 12.sp : 14.sp)),
            onPressed: () {
              pushNewScreenWithRouteSettings(
                context,
                settings: RouteSettings(name: '/add_edit_address'),
                screen: AddEditAddressScreen(),
                withNavBar: false,
                pageTransitionAnimation: PageTransitionAnimation.cupertino,
              );
            })
      ],
    );
  }
}
