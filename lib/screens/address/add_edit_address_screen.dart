import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/custom_dropdown_form_field.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/address/components/custom_form_field.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class AddEditAddressScreen extends StatefulWidget {
  final User user;
  final Address? address;

  const AddEditAddressScreen({super.key, this.address, required this.user});

  @override
  State<AddEditAddressScreen> createState() => _AddEditAddressScreenState();
}

class _AddEditAddressScreenState extends State<AddEditAddressScreen> {
  final formKey = GlobalKey<FormState>();

  final country = [
    "Ethiopia",
    "Kenya",
    "Somaliland",
    "Eritrea",
    "United States",
  ]; //Later get dropdown form api
  final city = [
    "Addis Ababa",
    "Nairobi",
    "Hargeisa",
    "Asmara",
    "New York",
    "Los Angeles"
  ];
  String? selectedCountry;
  String? selectedCity;
  final subCityController = TextEditingController();
  final woredaController = TextEditingController();
  final otherController = TextEditingController();
  String title = "Add";

  @override
  Widget build(BuildContext context) {
    if (widget.address != null) {
      title = "Edit";
      selectedCity = widget.address?.city;
      selectedCountry = widget.address?.country;
      subCityController.text = widget.address!.subCity;
      woredaController.text = widget.address!.woreda;
      if (widget.address?.other != null) {
        otherController.text = widget.address!.other!;
      }
    }
    return Scaffold(
        appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              "$title Address",
              style: const TextStyle(color: AppColors.primary),
            ),
            leading: BackButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              color: AppColors.primary,
            )),
        body: SingleChildScrollView(
          child: SafeArea(
            child: Container(
              alignment: Alignment.center,
              margin: EdgeInsets.symmetric(
                  horizontal: ScreenUtils.isTablet(context)
                      ? ScreenUtils.width(context) / 4
                      : 0),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomDropdownFormField(
                      labelText: "Country",
                      value: selectedCountry,
                      items: country,
                      onChanged: (val) {
                        setState(() {
                          selectedCountry = val as String;
                        });
                      },
                    ),
                    gap(context),
                    CustomDropdownFormField(
                      labelText: "City",
                      value: selectedCity,
                      items: city,
                      onChanged: (val) {
                        setState(() {
                          selectedCity = val as String;
                        });
                      },
                    ),
                    gap(context),
                    CustomFormField(
                      controller: subCityController,
                      name: "Sub-City",
                    ),
                    gap(context),
                    CustomFormField(
                      controller: woredaController,
                      name: "Woreda",
                    ),
                    gap(context),
                    CustomFormField(
                      controller: otherController,
                      name: "Other",
                      required: false,
                    ),
                    Button(
                      press: () async {
                        if (formKey.currentState!.validate()) {
                          final address = Address(
                              country: selectedCountry!,
                              city: selectedCity!,
                              subCity: subCityController.text,
                              woreda: woredaController.text,
                              other: otherController.text);
                          widget.user.addEditAddress(address);
                          print(widget.user.toJson());
                        }
                      },
                      text: "$title Address",
                    )
                  ],
                ),
              ),
            ),
          ),
        ));
  }

  Widget gap(BuildContext context) {
    return SizedBox(
      height: ScreenUtils.isTablet(context) ? 20 : 10,
    );
  }
}
