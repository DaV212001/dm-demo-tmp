import 'dart:async';

import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/custom_form_field.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/refresher.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class SaveLocationScreen extends StatefulWidget {
  final Address address;

  const SaveLocationScreen({super.key, required this.address});

  @override
  State<SaveLocationScreen> createState() => _SaveLocationScreenState();
}

class _SaveLocationScreenState extends State<SaveLocationScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();

  String title = "add".tr();
  bool awaitResponse = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.address.id != null) {
      title = "edit".tr();
      nameController.text = "${widget.address.specificAddress}";
    }
  }

  @override
  Widget build(BuildContext context) {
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
                    CustomFormField(
                      controller: nameController,
                      name: "location_name".tr(),
                    ),
                    SizedBox(height: 20.h),
                    Text(
                        "longitude".tr(args: [
                              widget.address.latLng!.longitude.toString()
                            ]) +
                            "\n" +
                            "latitude".tr(args: [
                              widget.address.latLng!.latitude.toString()
                            ]),
                        style: TextStyle(
                          fontSize: isTablet ? 10.sp : null,
                        )),
                    SizedBox(height: 20.h),
                    Button(
                      awaitResponse: awaitResponse,
                      press: () async {
                        if (formKey.currentState!.validate()) {
                          setState(() {
                            awaitResponse = true;
                          });
                          final address = Address(
                              id: widget.address.id,
                              country: "-------------",
                              type: Address.MAP_LOCATION,
                              latLng: LatLng(widget.address.latLng!.longitude,
                                  widget.address.latLng!.latitude),
                              specificAddress: nameController.text);
                          if (widget.address.id == null) {
                            createAddress(address);
                          } else {
                            updateAddress(address);
                          }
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

  Future<void> _delayedPop(BuildContext context) async {
    Navigator.of(context).popUntil((route) {
      final isAddress = route.settings.name == '/address';
      final isCheckout = route.settings.name == '/checkout';
      return isAddress || isCheckout;
    });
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
        context.read<Refresher>().triggerAddressRefresh();
        _delayedPop(context);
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
    return response;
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
        context.read<Refresher>().triggerAddressRefresh();
        _delayedPop(context);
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
    return response;
  }
}
