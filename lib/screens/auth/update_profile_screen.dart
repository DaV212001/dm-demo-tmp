import 'dart:io';

import 'package:e_commerce/components/auth/email_from_field.dart';
import 'package:e_commerce/components/auth/name_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/phone_form_field.dart';
import 'package:e_commerce/components/profile_widget.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/refresher.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class UpdateProfileScreen extends StatefulWidget {
  final User user;

  const UpdateProfileScreen({super.key, required this.user});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final picker = ImagePicker();
  late var profilePicture = null;
  bool isFile = false;
  bool awaitResponse = false;

  @override
  void initState() {
    profilePicture = widget.user.profilePicture;
    firstNameController.text = widget.user.firstName;
    lastNameController.text = widget.user.lastName;
    emailController.text = widget.user.email!;
    phoneNumberController.text = widget.user.phone!;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return Scaffold(
        appBar: const MainAppBar(
          title: "Update Profile",
          hasMainIcons: false,
          hasSearchField: false,
        ),
        body: Form(
          key: formKey,
          child: Padding(
            padding: EdgeInsets.only(
                left: isTablet ? 80.w : 40.w,
                right: isTablet ? 80.w : 40.w,
                top: isTablet ? 50.h : 10.h),
            child: ListView(
              physics: NeverScrollableScrollPhysics(),
              scrollDirection: Axis.vertical,
              children: [
                ProfileWidget(
                  imagePath: profilePicture,
                  hasEditButton: isFile || profilePicture != null,
                  isFile: isFile,
                  onClicked: showOptions,
                ),
                SizedBox(height: 15.h),
                Row(
                  children: [
                    NameFormField(
                      controller: firstNameController,
                      nameType: "first".tr(),
                    ),
                    SizedBox(width: 10.h),
                    NameFormField(
                      controller: lastNameController,
                      nameType: "last".tr(),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                EmailFormField(
                  controller: emailController,
                ),
                SizedBox(height: 20.h),
                PhoneFormField(controller: phoneNumberController),
                SizedBox(height: 20.h),
                Button(
                  awaitResponse: awaitResponse,
                  press: () async {
                    setState(() {
                      awaitResponse = true;
                    });
                    if (formKey.currentState!.validate()) {
                      widget.user.firstName = firstNameController.text;
                      widget.user.lastName = lastNameController.text;

                      final response = await updateAccount();

                      if (response.statusCode == 200) {
                        // The update was successful.
                        print("The update was successful.");
                        awaitResponse = false;
                        Navigator.pop(context);
                      } else {
                        // The update failed.
                        print("The update failed.");
                        awaitResponse = false;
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

  Widget buildName(User user) => Column(
        children: [
          Text(
            widget.user.firstName + " " + widget.user.lastName,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
          ),
          const SizedBox(height: 4),
          Text(
            widget.user.email!,
            style: TextStyle(color: Colors.grey),
          )
        ],
      );

  //Image Picker function to get image from gallery
  Future getImageFromGallery() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    setState(() {
      if (pickedFile != null) {
        profilePicture = File(pickedFile.path);
        isFile = true;
      }
    });
  }

  //Image Picker function to get image from camera
  Future getImageFromCamera() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    setState(() {
      if (pickedFile != null) {
        profilePicture = File(pickedFile.path);
        isFile = true;
      }
    });
  }

  //Show options to get image from camera or gallery
  Future showOptions() async {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        actions: [
          CupertinoActionSheetAction(
            child: Text(
              'Photo Gallery',
            ), //todo localization
            onPressed: () {
              // close the options modal
              Navigator.of(context).pop();
              // get image from gallery
              getImageFromGallery();
            },
          ),
          CupertinoActionSheetAction(
            child: Text('Camera'),
            onPressed: () {
              // close the options modal
              Navigator.of(context).pop();
              // get image from camera
              getImageFromCamera();
            },
          ),
        ],
      ),
    );
  }

  Future updateAccount() async {
    var response;
    final bool isTablet = ScreenUtils.isTablet(context);
    SnackBar success = SnackBar(
        content: Text(
      "Profile updated successfully", //todo localization
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    SnackBar failed = SnackBar(
        content: Text(
      "Profile updated failed",
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    try {
      UserService service = UserService();
      response = await service.updateProfile(
          widget.user, isFile ? profilePicture : null);
      print("==========response1 ==== ${response.statusCode}");
      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(success);
        context.read<Refresher>().triggerUserRefresh();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(failed);
        setState(() {
          awaitResponse = false;
        });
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
