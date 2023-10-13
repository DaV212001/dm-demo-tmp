import 'package:e_commerce/components/phone_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/auth/email_from_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ValidationScreen extends StatefulWidget {
  final String label;

  const ValidationScreen({super.key, required this.label});

  @override
  State<ValidationScreen> createState() => _ValidationScreenState();
}

class _ValidationScreenState extends State<ValidationScreen> {
  final controller = TextEditingController();
  final formKey = GlobalKey<FormState>(); //key for form

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MainAppBar(
            title: "validate_your".tr(args: [widget.label]), hasMainIcons: false),
        body: SingleChildScrollView(
          child: Container(
              padding: const EdgeInsets.only(
                left: 40,
                right: 40,
                top: 50,
              ),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 10),
                    Visibility(
                      visible: widget.label == "email".tr(),
                      replacement: EmailFormField(
                        controller: controller,
                      ),
                      child: PhoneFormField(
                        controller: controller,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Button(
                      awaitResponse: false,
                      press: () async {
                        if (formKey.currentState!.validate()) {
                          if (widget.label == "email".tr()) {
                            //Email validation code
                          } else {
                            //Phone number validation code
                          }
                        }
                      },
                      text: 'submit'.tr(),
                    ),
                  ],
                ),
              )),
        ));
  }
}
