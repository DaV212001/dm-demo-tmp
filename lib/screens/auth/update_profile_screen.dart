import 'dart:convert';
import 'package:e_commerce/components/auth/name_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  Future<http.Response> updateUserAccount(
      String first_name, String last_name) async {
    //TODO: MOVE TO USER SERVICE
    // Set the API endpoint
    final Uri url =
    Uri.https("api.digitalmerkato.co", "/api/update_account");
    // Get the access token from shared preferences
    final SharedPreferences shared = await SharedPreferences.getInstance();
    var access_token = shared.getString('access_token');

    // Create the request body
    final body = {
      'first_name': first_name,
      'last_name': last_name,
      'profile_picture': "profile_picture"
    };

    // Add the access token to the request headers
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $access_token'
    };

    // Make the POST request
    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(body),
    );

    return response;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const MainAppBar(
          title: "Update Profile",
          hasMainIcons: false,
          hasSearchField: false,
        ),
        body: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.only(
              left: 40,
              right: 40,
              top: 50,
            ),
            child: ListView(
              scrollDirection: Axis.vertical,
              children: [
                NameFormField(
                  controller: firstNameController,
                  nameType: "first".tr(),
                ),
                const SizedBox(height: 10),
                NameFormField(
                  controller: lastNameController,
                  nameType: "last".tr(),
                ),
                Button(
                  press: () async {
                    if (formKey.currentState!.validate()) {
                      //Send the form to the second sign up page for authentication and password generation.
                      final response = await updateUserAccount(
                          firstNameController.text, lastNameController.text);

                      if (response.statusCode == 200) {
                        // The update was successful.
                        print("The update was successful.");
                      } else {
                        // The update failed.
                        print("The update failed.");
                      }
                    }
                  },
                  text: 'submit'.tr(),
                )
              ],
            ),
          ),
        ));
  }
}
