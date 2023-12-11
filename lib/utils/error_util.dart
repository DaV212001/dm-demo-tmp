import 'package:e_commerce/models/error_data.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

class ErrorUtil {
  static ErrorData getErrorType(String type) {
    print(type);
    type = removeExceptionPrefix(type);
    switch (type) {
      case "500":
        return ErrorData(
          title: "500_title".tr(),
          body: "500_body".tr(),
          image: "assets/images/errors/internal_server.svg",
          buttonText: "refresh".tr(),
        );
      case "503":
        return ErrorData(
          title: "503_title".tr(),
          body: "503_body".tr(),
          image: "assets/images/errors/service_unavailable.svg",
          buttonText: "refresh".tr(),
        );
      case "404":
        return ErrorData(
          title: "404_title".tr(),
          body: "404_body".tr(),
          image: "assets/images/errors/not_found.svg",
          buttonText: "refresh".tr(),
        );
      case "504":
        return ErrorData(
          title: "504_title".tr(),
          body: "504_body".tr(),
          image: "assets/images/errors/gateway_timeout.svg",
          buttonText: "refresh".tr(),
        );
      case "401":
        return ErrorData(
          title: "401_title".tr(),
          body: "401_body".tr(),
          image: "assets/images/errors/unauthorized.svg",
          buttonText: "refresh".tr(),
        );
      case "403":
        return ErrorData(
          title: "403_title".tr(),
          body: "403_body".tr(),
          image: "assets/images/errors/forbidden.svg",
          buttonText: "Go Back",
        );
      case "429":
        return ErrorData(
          title: "429_title".tr(),
          body: "429_body".tr(),
          image: "assets/images/errors/too_many_requests.svg",
          buttonText: "Retry",
        );
      case "empty_cart":
        return ErrorData(
          title: "empty_cart_title".tr(),
          body: "empty_cart_body".tr(),
          image: "assets/images/errors/empty_cart.svg",
        );
      case "empty_list":
        return ErrorData(
          title: "empty_item_list_title".tr(),
          body: "empty_item_list_body".tr(),
          image: "assets/images/errors/empty_list.svg",
        );
      case "empty_order_list":
        return ErrorData(
          title: "empty_order_list_title".tr(),
          body: "empty_order_list_body".tr(),
          image: "assets/images/errors/empty_order.svg",
          buttonText: "refresh".tr(),
        );
      case "empty_search_list":
        return ErrorData(
          title: "empty_search_list_title".tr(),
          body: "empty_search_list_body".tr(),
          image: "assets/images/errors/empty_list.svg",
        );
      case "empty_transaction_list":
        return ErrorData(
          title: "empty_wallet_title".tr(),
          body: "empty_wallet_body".tr(),
          image: "assets/images/errors/empty_wallet_transaction.svg",
        );
      case "empty_search_query":
        return ErrorData(
          title: "empty_search_query_title".tr(),
          body: "",
          image: "assets/images/errors/empty_search_query.svg",
        );
      case "empty_address_list":
        return ErrorData(
          title: "empty_addresses_title".tr(),
          body: "empty_addresses_body".tr(),
          image: "assets/images/errors/empty_address.svg"
        );
      case "empty_notification_list":
        return ErrorData(
            title: "empty_notifications_title".tr(),
            body: "empty_notifications_body".tr(),
            image: "assets/images/errors/empty_notification.svg"
        );
      case "no_internet":
        return ErrorData(
          title: "no_connection".tr(),
          body: "no_connection_text".tr(),
          image: "assets/images/errors/no_connection.svg",
          buttonText: "refresh".tr(),
        );
      default:
        return ErrorData(
          title: "unknown_title".tr(),
          body: "unknown_body".tr(),
          image: "assets/images/errors/unknown.svg",
          buttonText: "refresh".tr(),
        );
    }
  }

  static String removeExceptionPrefix(String errorMessage) {
    const exceptionPrefix = 'Exception: ';
    if (errorMessage.startsWith(exceptionPrefix)) {
      return errorMessage.substring(exceptionPrefix.length);
    }
    return errorMessage;
  }

  static Future<void> checkConnection() async {
    final bool isConnected = await InternetConnectionChecker().hasConnection;
    try {
      if (!isConnected) {
        throw Exception("no_internet");
      }
    } catch (error) {
      print(error);
      rethrow;
    }
  }
}
