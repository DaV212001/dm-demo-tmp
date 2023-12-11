import 'package:e_commerce/components/address/custom_dropdown_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/custom_form_field.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/address/location_selection_screen.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/permission_manager.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddEditAddressScreen extends StatefulWidget {
  final Address? address;
  final Function() refresh;

  const AddEditAddressScreen({super.key, this.address, required this.refresh});

  @override
  State<AddEditAddressScreen> createState() => _AddEditAddressScreenState();
}

class _AddEditAddressScreenState extends State<AddEditAddressScreen> {
  final formKey = GlobalKey<FormState>();

  final country = ["Ethiopia"]; //Later get dropdown form api
  final city = [
    "Addis Ababa",
  ];
  String? selectedCountry;
  String? selectedCity;
  final subCityController = TextEditingController();
  final otherController = TextEditingController();
  String title = "add".tr();
  bool awaitResponse = false;

  @override
  void initState() {
    if (widget.address != null) {
      title = "edit".tr();
      selectedCity = widget.address?.city;
      selectedCountry = widget.address?.country;
      subCityController.text = widget.address!.region!;
      if (widget.address?.specificAddress != null) {
        otherController.text = widget.address!.specificAddress!;
      }
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
                    // CustomDropdownFormField(
                    //   labelText: "country".tr(),
                    //   value: selectedCountry,
                    //   items: country,
                    //   onChanged: (val) {
                    //     setState(() {
                    //       selectedCountry = val as String;
                    //     });
                    //   },
                    // )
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
                      controller: otherController,
                      name: "specific_address".tr(),
                      required: false,
                    ),
                    if (widget.address == null && isTablet) gap(context),
                    Visibility(
                      visible: widget.address == null,
                      child: TextButton(
                        onPressed: () {
                          PermissionManager pm = PermissionManager();
                          pm.alertLocationUse(
                              context,
                              () => {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            LocationSelectionScreen(
                                          refresh: widget.refresh,
                                        ),
                                        settings: RouteSettings(
                                            name: '/location_selector'),
                                      ),
                                    )
                                  });
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              color: theme.colorScheme.primary,
                              size: isTablet ? 18.sp : null,
                            ),
                            Text(
                              "use_location_instead".tr(),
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
                      awaitResponse: awaitResponse,
                      press: () async {
                        if (formKey.currentState!.validate()) {
                          setState(() {
                            awaitResponse = true;
                          });
                          final address = Address(
                              id: widget.address?.id,
                              type: Address.TEXT_ADDRESS,
                              country: "Ethiopia",
                              city: selectedCity!,
                              region: subCityController.text,
                              specificAddress: otherController.text);
                          if (widget.address == null) {
                            createAddress(address);
                          } else {
                            updateAddress(address);
                          }
                          // widget.user?.addEditAddress(address);
                          // print(widget.user?.toJson());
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

  void createAddress(Address address) async {
    var response;
    final bool isTablet = ScreenUtils.isTablet(context);
    SnackBar success = SnackBar(
        content: Text(
      'create_address_successful'.tr(),
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    SnackBar failed = SnackBar(
        content: Text(
      'create_address_failed'.tr(),
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    try {
      UserService service = UserService();
      response = await service.registerAddress(address);
      // Check the response status code.
      if (response.statusCode == 200) {
        // Create address was successful.
        ScaffoldMessenger.of(context).showSnackBar(success);
        widget.refresh();
        Navigator.pop(context);
      } else {
        // The login failed.
        setState(() {
          awaitResponse = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(failed);
      }
    } catch (e) {
      print(e);
      setState(() {
        awaitResponse = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(failed);
    }
    print(response);
  }

  void updateAddress(Address address) async {
    var response;
    final bool isTablet = ScreenUtils.isTablet(context);
    SnackBar success = SnackBar(
        content: Text(
      'update_address_successful'.tr(),
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    SnackBar failed = SnackBar(
        content: Text(
      'update_address_failed'.tr(),
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    try {
      UserService service = UserService();
      response = await service.updateAddress(address);
      // Check the response status code.
      if (response.statusCode == 200) {
        // Create address was successful.
        ScaffoldMessenger.of(context).showSnackBar(success);
        widget.refresh();
        Navigator.pop(context);
      } else {
        // The login failed.
        setState(() {
          awaitResponse = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(failed);
      }
    } catch (e) {
      print(e);
      setState(() {
        awaitResponse = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(failed);
    }
    print(response);
  }
}
