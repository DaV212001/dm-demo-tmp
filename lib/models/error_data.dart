import 'package:easy_localization/easy_localization.dart';

class ErrorData {
  String title;
  String body;
  String image;
  String? buttonText;

  ErrorData(
      {required this.title,
      required this.body,
      required this.image,
      this.buttonText});

  static ErrorData getErrorType(String type) {
    if (type == "500") {
      return ErrorData(
        title: "500_title".tr(),
        body: "500_body".tr(),
        image: "assets/images/errors/internal_server.svg",
        buttonText: "refresh".tr(),
      );
    } else if (type == "503") {
      return ErrorData(
        title: "503_title".tr(),
        body: "503_body".tr(),
        image: "assets/images/errors/service_unavailable.svg",
        buttonText: "refresh".tr(),
      );
    } else if (type == "404") {
      return ErrorData(
        title: "404_title".tr(),
        body: "404_body".tr(),
        image: "assets/images/errors/not_found.svg",
        buttonText: "refresh".tr(),
      );
    } else if (type == "empty_cart") {
      return ErrorData(
        title: "empty_cart_title".tr(),
        body: "empty_cart_body".tr(),
        image: "assets/images/errors/empty_cart.svg",
      );
    } else if (type == "empty_list") {
      return ErrorData(
        title: "empty_item_list_title".tr(),
        body: "empty_item_list_body".tr(),
        image: "assets/images/errors/empty_list.svg",
      );
    } else {
      print("hereeeeeee +++++++++++++++++++++++++++++++++");
      return ErrorData(
        title: "empty_item_list_title".tr(),
        body: "empty_item_list_body".tr(),
        image: "assets/images/errors/empty_list.svg",
      );
    }
  }
}
