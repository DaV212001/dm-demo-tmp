import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/screens/auth/components/email_from_field.dart';
import 'package:e_commerce/screens/auth/components/phone_form_field.dart';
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
            title: "Validate your ${widget.label}", hasMainIcons: false),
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
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 10),
                    Visibility(
                      visible: widget.label == "Phone number",
                      replacement: EmailFormField(
                        controller: controller,
                      ),
                      child: PhoneFormField(
                        controller: controller,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Button(
                      press: () async {
                        if (formKey.currentState!.validate()) {
                          if (widget.label == "Email") {
                            //TODO Email validation code
                          } else {
                            //TODO Phone number validation code
                          }
                        }
                      },
                      text: 'Submit',
                    ),
                  ],
                ),
              )),
        ));
  }
}
