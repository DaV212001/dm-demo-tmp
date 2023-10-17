import 'dart:async';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/custom_form_field.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SaveLocationScreen extends StatefulWidget {
  final Address address;

  const SaveLocationScreen(
      {super.key, required this.address});

  @override
  State<SaveLocationScreen> createState() => _SaveLocationScreenState();
}

class _SaveLocationScreenState extends State<SaveLocationScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();

  String title = "add".tr();

  @override
  Widget build(BuildContext context) {
    if (widget.address.name != null) {
      title = "edit".tr();
      nameController.text = "${widget.address.name}";
      descriptionController.text = widget.address.description ?? "";
    }
    return Scaffold(
        appBar: MainAppBar(
          title: "_address".tr(args: [title]),
          hasMainIcons: false,
        ),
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
                    CustomFormField(
                      controller: nameController,
                      name: "Location name",
                    ),
                    SizedBox(
                      height: ScreenUtils.isTablet(context) ? 20 : 20,
                    ),
                    CustomFormField(
                      controller: descriptionController,
                      name: "Description",
                      hint: "Description(Optional)",
                      required: false,
                      maxLines: 2,
                    ),
                    SizedBox(
                      height: ScreenUtils.isTablet(context) ? 20 : 10,
                    ),
                    Text(
                        "Longitude: ${widget.address.latLng?.longitude}\n\nLatitude: ${widget.address.latLng?.latitude}"),
                    SizedBox(
                      height: ScreenUtils.isTablet(context) ? 20 : 25,
                    ),
                    Button(
                      press: () async {
                        if (formKey.currentState!.validate()) {
                          saveLocation();
                          _delayedPop(context);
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

  void saveLocation() {}

  Future<void> _delayedPop(BuildContext context) async {
    Navigator.of(context).popUntil((route) {
      final isAddress = route.settings.name == '/address';
      final isCheckout = route.settings.name == '/checkout';
      return isAddress || isCheckout;
    });
  }
}
