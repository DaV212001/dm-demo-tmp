import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/custom_dropdown_form_field.dart';
import 'package:e_commerce/components/email_phone_number_form_field.dart';
import 'package:e_commerce/components/name_form_field.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/auth/signup_screen1.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

import '../../components/email_from_field2.dart';

class SignupScreen0 extends StatefulWidget {
  const SignupScreen0({super.key});

  @override
  State<SignupScreen0> createState() => _SignupScreen0State();
}

class _SignupScreen0State extends State<SignupScreen0> {
  _SignupScreen0State() {
    selectedCountry = country[0];
    selectedCity = city[0];
  }

  late User personModel;
  final UserService service = UserService();
  final emailController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final country = ["Ethiopia", "Kenya", "Somaliland", "Eritrea"];
  String selectedCountry = "";
  final city = ["Addis Ababa", "Nairobi", "Hargeisa", "Asmara"];
  String selectedCity = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text("Create Account",style: TextStyle(color: AppColors.primary),),
            leading: BackButton(
              onPressed: (){
                Navigator.of(context).pop();
              },
              color: AppColors.primary,
            )
        ),
        body: SingleChildScrollView(
      child: SafeArea(
        child: Container(
          padding: const EdgeInsets.only(left: 40, right: 40, top: 30),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    NameFormField(
                      controller: firstNameController,
                      nameType: "First ",
                    ),
                    const SizedBox(width: 10),
                    NameFormField(
                      controller: lastNameController,
                      nameType: "Last ",
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                EmailFormField2(
                  controller: emailController,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  keyboardType: TextInputType.number,
                  controller: phoneNumberController,
                  decoration: const InputDecoration(
                    labelText: "Phone number",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone),
                  ),
                      validator:  (value) {
                bool phone_number_valid =
                RegExp(r'^(?:[+0]9)?[0-9]{10}$').hasMatch(value!);
                if (value.isEmpty) {
                return "Phone number is required";
                } else if (!phone_number_valid) {
                return "Enter a valid phone number";
                }
                return null;
                },
                ),
                const SizedBox(height: 20),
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
                Button(
                  press: () async {
                    if (formKey.currentState!.validate()) {
                      //Send the form to the second sign up page for authentication and password generation.
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => SignupScreen1(
                                firstName: firstNameController.text,
                                lastName: lastNameController.text,
                                email: emailController.text,
                                phoneNumber: phoneNumberController.text,
                                country: selectedCountry,
                                city: selectedCity,
                              )));
                    }
                  },
                  text: 'Signup',
                )
              ],
            ),
          ),
        ),
      ),
    ));
  }
}
