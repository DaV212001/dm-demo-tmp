import 'package:flutter/material.dart';

import '../../components/button.dart';
import '../../components/main_app_bar.dart';
import 'components/name_form_field.dart';

class ChangeProfile extends StatefulWidget {
  const ChangeProfile({super.key});

  @override
  State<ChangeProfile> createState() => _ChangeProfileState();
}

class _ChangeProfileState extends State<ChangeProfile> {
  final emailController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const MainAppBar(title: "Update Profile", hasMainIcons: false),
        body: SingleChildScrollView(
          child: SafeArea(
            child: Container(
              padding: const EdgeInsets.only(left: 40, right: 40, top: 30),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    NameFormField(
                      controller: firstNameController,
                      nameType: "First ",
                    ),
                    const SizedBox(height: 20),
                    NameFormField(
                      controller: lastNameController,
                      nameType: "Last ",
                    ),
                    Button(
                      press: () async {
                        if (formKey.currentState!.validate()) {
                          //Send the form to the second sign up page for authentication and password generation.

                        }
                      },
                      text: 'Submit',
                    )
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
