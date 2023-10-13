import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerUtil{
  static final ImagePicker picker = ImagePicker();
  static XFile? _image = null;


  //Image Picker function to get image from gallery
  Future<XFile?> getImageFromGallery() async {
    return await picker.pickImage(source: ImageSource.gallery);

  }

  //Image Picker function to get image from camera
  Future<XFile?> getImageFromCamera() async {
    return await picker.pickImage(source: ImageSource.camera);
  }

  //Show options to get image from camera or gallery
  Future showOptions(BuildContext context) async {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        actions: [
          CupertinoActionSheetAction(
            child: Text('Photo Gallery'),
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
}