import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/screens/auth/components/email_from_field.dart';
import 'package:e_commerce/screens/auth/components/phone_form_field.dart';
import 'package:e_commerce/utils/app_colors.dart';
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
        appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              "Validate your ${widget.label}",
              style: const TextStyle(color: AppColors.primary),
            ),
            leading: BackButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              color: AppColors.primary,
            )),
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
                      visible: widget.label == "Email",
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
                            //Email validation code
                          } else {
                            //Phone number validation code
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
