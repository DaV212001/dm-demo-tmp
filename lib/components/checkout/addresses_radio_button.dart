import 'package:e_commerce/screens/address/location_selection_screen.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

import '../../models/address.dart';
import '../../screens/address/add_edit_address_screen.dart';

class AddressRadioButton extends StatefulWidget {
  final List<Address> addresses;
  final Function(bool) onAddressSelected;
  final Function(Address)? addressSelected;
  final Function() refresh;

  AddressRadioButton(
      {Key? key,
      required this.onAddressSelected,
      this.addressSelected,
      required this.addresses,
      required this.refresh})
      : super(key: key);

  @override
  State<AddressRadioButton> createState() => _AddressRadioButtonState();
}

class _AddressRadioButtonState extends State<AddressRadioButton> {
  Address? _radioValue;
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widget.addresses.map((address) {
        return buildTile(address);
      }).toList(),
    );
  }

  Widget buildTile(Address address) {
    TextStyle _style = TextStyle(
        fontSize: 14.sp, color: Theme.of(context).colorScheme.tertiary);
    List<Widget> children;
    if (address.type == Address.TEXT_ADDRESS) {
      children = [
        Text(
          address.country!,
          style:
              TextStyle(fontSize: 16.sp, color: Theme.of(context).primaryColor),
        ),
        Text(address.city!, style: _style),
        Text(address.region!, style: _style),
        Text(address.specificAddress ?? "", style: _style),
      ];
    } else {
      children = [
        Text(
          address.specificAddress!,
          style: TextStyle(fontSize: 16, color: Theme.of(context).primaryColor),
        ),
        Text(
            "longitude".tr(args: [
                  address.latLng!.longitude.toString().substring(0, 10)
                ]) +
                "...\n" +
                "latitude".tr(args: [
                  address.latLng!.latitude.toString().substring(0, 10)
                ]) +
                "...",
            style: _style),
      ];
    }

    return RadioListTile<Address>(
      title: Flex(
        direction: Axis.horizontal,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: children,
            ),
          ),
          TextButton(
            child: Text(
              'edit'.tr(),
              style: TextStyle(
                  fontSize: ScreenUtils.isTablet(context) ? 14.sp : 16.sp,
                  color: Theme.of(context).primaryColor),
            ),
            onPressed: () {
              if (address.type == Address.TEXT_ADDRESS) {
                pushNewScreenWithRouteSettings(
                  context,
                  settings: RouteSettings(name: '/add_edit_address'),
                  screen: AddEditAddressScreen(
                    address: address,
                    refresh: widget.refresh,
                  ),
                  withNavBar: false,
                  pageTransitionAnimation: PageTransitionAnimation.cupertino,
                );
              } else {
                pushNewScreenWithRouteSettings(
                  context,
                  settings: RouteSettings(name: '/location_selector'),
                  screen: LocationSelectionScreen(
                    address: address,
                    refresh: widget.refresh,
                  ),
                  withNavBar: false,
                  pageTransitionAnimation: PageTransitionAnimation.cupertino,
                );
              }

              print("Edit");
              print("edit ${address.country}");
              print(address.city);
              print(address.region);
              print(address.specificAddress);
            },
          )
        ],
      ),
      value: address,
      groupValue: _radioValue,
      onChanged: (value) {
        setState(() {
          _radioValue = value;
          widget.addressSelected!(_radioValue!);
          widget.onAddressSelected(true);
          print(value);
        });
      },
    );
  }
}
