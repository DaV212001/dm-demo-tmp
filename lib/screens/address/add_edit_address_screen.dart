import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/address/custom_dropdown_form_field.dart';
import 'package:e_commerce/components/custom_form_field.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/address/location_selection_screen.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddEditAddressScreen extends StatefulWidget {
  final User? user;
  final Address? address;

  const AddEditAddressScreen({super.key, this.address, this.user});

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
  String title = "add".tr();

  @override
  Widget build(BuildContext context) {
    if (widget.address != null) {
      title = "edit".tr();
      selectedCity = widget.address?.city;
      selectedCountry = widget.address?.country;
      subCityController.text = widget.address!.subCity!;
      woredaController.text = widget.address!.woreda!;
      if (widget.address?.other != null) {
        otherController.text = widget.address!.other!;
      }
    }
    ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Scaffold(
        appBar: MainAppBar(
          title: "_address".tr(args: [title]),
          hasMainIcons: false,
        ),
        body: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                left: isTablet ? 80.w : 40.w,
                right: isTablet ? 80.w : 40.w,
                top: isTablet ? 50.h : 10.h),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomDropdownFormField(
                      labelText: "country".tr(),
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
                      labelText: "city".tr(),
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
                      name: "sub_city".tr(),
                    ),
                    gap(context),
                    CustomFormField(
                      controller: woredaController,
                      name: "woreda".tr(),
                    ),
                    gap(context),
                    CustomFormField(
                      controller: otherController,
                      name: "other".tr(),
                      required: false,
                    ),
                    if(widget.address == null && isTablet)
                    gap(context),
                    Visibility(
                      visible: widget.address == null,
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LocationSelectionScreen(),
                              settings:
                                  RouteSettings(name: '/location_selector'),
                            ),
                          );
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              color: theme.colorScheme.primary,
                              size: isTablet? 18.sp : null,
                            ),
                            Text(
                              "Use location instead.",//Todo localization
                              style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14.sp,
                                  color: theme.colorScheme.primary),
                            )
                          ],
                        ),
                      ),
                    ),
                    gap(context),
                    Button(
                      press: () async {
                        if (formKey.currentState!.validate()) {
                          final address = Address(
                              type: Address.TEXT_ADDRESS,
                              country: selectedCountry!,
                              city: selectedCity!,
                              subCity: subCityController.text,
                              woreda: woredaController.text,
                              other: otherController.text);
                          widget.user?.addEditAddress(address);
                          print(widget.user?.toJson());
                          Navigator.pop(context);
                        }
                      },
                      text: "_address".tr(args: [title]),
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
      height: 20.h,
    );
  }
}
