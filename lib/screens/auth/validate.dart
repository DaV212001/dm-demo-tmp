import 'package:flutter/material.dart';

import '../../components/button.dart';
import '../../components/email_from_field2.dart';
import '../../components/email_phone_number_form_field.dart';
import '../../utils/app_colors.dart';

class Validate extends StatefulWidget {
  late String label;
  Validate({super.key,required this.label});

  @override
  State<Validate> createState() => _ValidateState();
}

class _ValidateState extends State<Validate> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>(); //key for form
  bool passwordToggle = true;
  late bool email;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text("Validate your ${widget.label}",style: TextStyle(color: AppColors.primary),),
            leading: BackButton(
              onPressed: (){
                Navigator.of(context).pop();
              },
              color: AppColors.primary,
            )
        ),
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
                    Visibility(visible: widget.label == "Email",
                      replacement: EmailFormField2(
                        controller: emailController,
                      ),child:  EmailOrPhoneNumberFormField(
                      controller: emailController,
                    ),
                    ),
                    const SizedBox(height: 10),
                    Button(
                      press: () async {
                        if (formKey.currentState!.validate()) {
                            if(widget.label == "Email"){

                              //Email validation code

                            }else{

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

