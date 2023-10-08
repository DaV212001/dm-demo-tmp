import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../models/address.dart';
import '../../utils/app_colors.dart';
import '../../screens/address/add_edit_address_screen.dart';

class RadioAddressButton extends StatefulWidget {
  final Function(bool) onAddressSelected;
  late Function(Address)? addressSelected;

  RadioAddressButton(
      {Key? key,
        required this.onAddressSelected,
        this.addressSelected})
      : super(key: key);

  @override
  State<RadioAddressButton> createState() => _RadioAddressButtonState();
}

class _RadioAddressButtonState extends State<RadioAddressButton> {
  Address? _radioValue;
  bool isSelected = false;
  List<Address> addresses = [
    Address(
        country: 'Ethiopia',
        city: 'Addis Ababa',
        subCity: 'Bole',
        woreda: '123 Main Street'),
    Address(
        country: 'Kenya',
        city: 'Nairobi',
        subCity: 'Westlands',
        woreda: '456 Elm Street')
  ];
  @override
  Widget build(BuildContext context) {
    TextStyle _style = TextStyle(fontSize: 14, color: Colors.black);
    return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var address in addresses)
            RadioListTile<Address>(
              title: Flex(
                direction: Axis.horizontal,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          address.country,
                          style:
                          TextStyle(fontSize: 16, color: AppColors.primary),
                        ),
                        Text(address.city, style: _style),
                        Text(address.subCity, style: _style),
                        Text(address.woreda, style: _style),
                      ],
                    ),
                  ),
                  TextButton(
                    child: Text('edit'.tr()),
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  AddEditAddressScreen(address: address)));
                      print("Edit");
                      print("edit ${address.country}");
                      print(address.city);
                      print(address.subCity);
                      print(address.woreda);
                    },
                  )
                ],
              ),
              value: address,
              groupValue: _radioValue,
              onChanged: (value) {
                setState(() {
                  _radioValue = value;
                  widget!.addressSelected!(_radioValue!);
                  widget.onAddressSelected(true);

                  //TODO send the address to the api
                  print(value);
                  print(address.country);
                  print(address.city);
                  print(address.subCity);
                  print(address.woreda);
                });
              },
            ),
        ]);
  }
}
