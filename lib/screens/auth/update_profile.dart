import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../components/button.dart';
import '../../components/main_app_bar.dart';
import '../../models/user.dart';
import 'components/name_form_field.dart';

class ChangeProfile extends StatefulWidget {
  const ChangeProfile({super.key});

  @override
  State<ChangeProfile> createState() => _ChangeProfileState();
}

class _ChangeProfileState extends State<ChangeProfile> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  Future<http.Response> updateUserAccount(String first_name, String last_name) async {
    // Set the API endpoint
    final Uri url = Uri.parse('https://api.digitalmerkato.co/api/update_account');
    final SharedPreferences shared = await SharedPreferences.getInstance();
    var access_token = shared.getString('access_token');
    var token = User.token;
    // Create the request body
    final body = {
      'first_name': first_name,
      'last_name': last_name,
      'profile_picture': "profile_picture"
    };
    print("==token== ${token}");

    final response = await http.post(
      // url
      Uri.https("api.digitalmerkato.co", "/api/update_account"),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json'
      },
      body: jsonEncode(body),
    );
    print("====response==== ${response.statusCode}");

    return response;
  }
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
                          await updateUserAccount(firstNameController.text, lastNameController.text);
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
