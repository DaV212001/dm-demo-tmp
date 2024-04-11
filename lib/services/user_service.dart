import 'dart:convert';
import 'dart:io';

import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/models/order_info.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/models/wallet_transaction.dart';
import 'package:e_commerce/utils/constants.dart';
import 'package:http/http.dart' as http;

import 'authorization_service.dart';
import 'firebase_service.dart';

class UserService {
  Future<http.Response> registerUser(User user) async {
    print("Register");
    var response = await http.post(Uri.parse("${Constants.API}/register"),
        headers: {"Content-type": "application/json"},
        body: json.encode(user.toJson()));
    print("Response Body  == ${response.body} == Response Body");
    print("Response statusCode  == ${response.statusCode} == Response statusCode");
    return response;
  }

  Future<User> fetchLoggedInUser() async {
    final access_token = await AuthService.getAuthorizationToken();
    final response = await http.get(
      Uri.parse("${Constants.API}/account"),
      headers: {
        "Content-type": "application/json",
        'Authorization': 'Bearer $access_token',
      },
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      print("User Date Retrieved ${jsonData['data']}");
      final user = User.fromJson(jsonData['data']);
      return user;
    } else {
      throw Exception(response.statusCode.toString());
    }
  }

  Future<http.Response> login(String email_or_phone, String password) async {
    print("Logging in");
    final response = await http.post(
      Uri.parse("${Constants.API}/login"),
      body: {
        'email_or_phone': email_or_phone,
        'password': password,
      },
    );
    print("response.body ${response.body}");
    final jsonData = json.decode(response.body);
    print("jsonData ${jsonData['message']}");
    print(jsonData);
    print(jsonData["message"]);
    if (jsonData["message"] == "The user is not verified") {
      return response;
    } else if (jsonData["message"] ==
        "The provided credentials are incorrect.") {
      return response;
    } else if (jsonData["message"] == "Login Successfully") {
      var access_token = jsonDecode(response.body)['token'];
      await AuthService.setAuthorizationToken(access_token);
      await FirebaseService().checkTokenRegistration(true);
      print("Login token = ${access_token}");
      return response;
    } else {
      return response;
    }
  }

  Future<http.Response> changePassword(
      String password, String new_password) async {
    print("Changing password");
    final Uri url = Uri.parse("${Constants.API}/change_password");

    final access_token = await AuthService.getAuthorizationToken();
    final body = {"password": password, "new_password": new_password};
    final response = await http.patch(url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $access_token'
        },
        body: jsonEncode(body));
    print("response = ${response.statusCode}");
    return response;
  }

  Future<http.Response> updateUserAccount(
      String first_name, String last_name) async {
    final Uri url = Uri.parse("${Constants.API}/change_password");

    final access_token = await AuthService.getAuthorizationToken();

    final body = {
      "first_name": first_name,
      "last_name": last_name,
      "profile_picture": null
    };

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $access_token'
      },
      body: jsonEncode(body),
    );

    return response;
  }

  Future<List<Address>> fetchAddress(int pageKey, bool fetchAll) async {
    final access_token = await AuthService.getAuthorizationToken();
    print("access_token $access_token");
    String url = fetchAll
        ? "${Constants.API}/get_address?page=${pageKey}&populate=true&paginate=15"
        : "${Constants.API}/get_address";
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-type": "application/json",
        'Authorization': 'Bearer $access_token',
      },
    );
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final List<dynamic> addresses = jsonData["data"]["data"];
      final List<Address> listOfAddress = addresses.map((address) {
        return Address.fromJson(address);
      }).toList();
      return listOfAddress;
    } else {
      throw Exception(response.statusCode.toString());
    }
  }

  Future<http.Response> registerAddress(Address address) async {
    final access_token = await AuthService.getAuthorizationToken();
    var response = await http.post(Uri.parse("${Constants.API}/create_address"),
        headers: {
          "Content-type": "application/json",
          'Authorization': 'Bearer $access_token',
        },
        body: json.encode([Address.toAPIJson(address)]));
    print(json.encode([Address.toAPIJson(address)]));
    if (response.statusCode == 200) {
      print("response: " + response.body);

      return response;
    } else {
      throw Exception(response.statusCode.toString());
    }
  }

  Future<http.Response> updateAddress(Address address) async {
    final access_token = await AuthService.getAuthorizationToken();
    print(json.encode(Address.toAPIJson(address)));
    print("${Constants.API}/update_address/${address.id}");
    var response = await http.patch(
        Uri.parse("${Constants.API}/update_address/${address.id}"),
        headers: {
          "Content-type": "application/json",
          'Authorization': 'Bearer $access_token',
        },
        body: json.encode(Address.toAPIJson(address)));
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      print(jsonData);
      return response;
    } else {
      throw Exception(response.statusCode.toString());
    }
  }

  Future<http.Response> deleteAddress(Address address) async {
    final access_token = await AuthService.getAuthorizationToken();
    print(address.id);
    var response = await http.delete(
        Uri.parse("${Constants.API}/delete_address/${address.id}"),
        headers: {
          "Content-type": "application/json",
          'Authorization': 'Bearer $access_token',
        },
        body: json.encode(Address.toAPIJson(address)));
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      print(jsonData);
      return response;
    } else {
      throw Exception(response.statusCode.toString());
    }
  }

  static Future<http.Response> verifyPhone(String phone, String otp) async {
    final body = {"otp": otp, "phone_number": phone};
    print(body);
    var requestBody = jsonEncode(body);
    print(body);
    print(requestBody);
    final response = await http.post(Uri.parse("${Constants.API}/verify_otp"),
        headers: {'Accept': 'application/json'},
        body: {"otp": otp, "phone_number": phone});

    return response;
  }

  static Future<http.Response> resendOtp(String phone) async {
    final body = {"phone_number": phone};
    print("Phone number to be verified $phone");
    print("Verification body $body");
    final response = await http.post(Uri.parse("${Constants.API}/resend_otp"),
        headers: {'Accept': 'application/json'}, body: {"phone_number": phone});
    print(response.body);
    return response;
  }

  static Future<http.Response> resetPassword(
      String phone, String otp, String password) async {
    final body = {"phone_number": phone, "otp": otp, "password": password};
    var requestBody = jsonEncode(body);
    print(body);
    print(requestBody);
    final response = await http.post(
        Uri.parse("${Constants.API}/reset_password"),
        headers: {'Accept': 'application/json'},
        body: {"phone_number": phone, "otp": otp, "password": password});

    return response;
  }

  Future<http.Response> sendOrder(Map<String, dynamic> order) async {
    final requestBody = jsonEncode(order);
    print("requestBody =========== $requestBody");
    final access_token = await AuthService.getAuthorizationToken();

    print("access_token $access_token");

    var response = await http.post(Uri.parse("${Constants.API}/create_order"),
        headers: {
          "Content-type": "application/json",
          'Authorization': 'Bearer $access_token'
        },
        body: requestBody);
    print("Response Body  == ${response.body} == Response Body");
    return response;
  }

  Future<List<OrderInfo>> fetchOrders(int pageKey) async {
    // /get_orders?paginate=10&populate=true
    // print("fetchOrders pageKey = $pageKey");
    final access_token = await AuthService.getAuthorizationToken();
    print("access_token $access_token");
    //?paginate=${pageKey}&populate=true&order_by=asc
    final response = await http.get(
      Uri.parse(
          "${Constants.API}/order_by_reference?paginate=15&page=${pageKey}&populate=true&order_by=desc"),
      headers: {
        "Content-type": "application/json",
        'Authorization': 'Bearer ${access_token}'
        //Later update when create order is made
      },
    );
    print(
        "===================================================== =====================================================");
    print(response.body);
    print(
        "===================================================== =====================================================");
    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = json.decode(response.body);
      final List<dynamic> orders = jsonData["data"];
      final List<OrderInfo> listOfOrders = orders.map((oneOrder) {
        final List<dynamic> order = oneOrder;
        return OrderInfo.fromJsonGroup(order);
      }).toList();
      return listOfOrders;
    } else {
      throw Exception(response.statusCode.toString());
    }
  }

  Future<http.Response> updateProfile(User user, File? image) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse("${Constants.API}/update_account"),
    );

    final access_token = await AuthService.getAuthorizationToken();
    request.headers['Authorization'] = 'Bearer $access_token';

    request.fields['first_name'] = user.firstName;
    request.fields['last_name'] = user.lastName;
    // request.fields['email'] = user.lastName;

    if (image != null) {
      var fileStream = http.ByteStream(image.openRead());
      var length = await image.length();

      var multipartFile = http.MultipartFile(
        'profile_picture',
        fileStream,
        length,
        filename: image.path.split('/').last,
      );

      request.files.add(multipartFile);
    }

    var response = await request.send();

    var responseString = await response.stream.bytesToString();

    print("Response Body  == $responseString == Response Body");

    return http.Response(responseString, response.statusCode);
  }

  Future<http.Response> make_deposit(int bank_id, String amount) async {
    final access_token = await AuthService.getAuthorizationToken();
    print("access_token $access_token");
    int deposit_amount = int.parse(amount);
    var response = await http.post(Uri.parse("${Constants.API}/make_deposit"),
        headers: {
          "Content-type": "application/json",
          'Authorization': 'Bearer ${access_token}'
        },
        body: json.encode({"bank_id": bank_id, "amount": deposit_amount}));
    print("Response Body  == ${response.body} == Response Body");
    return response;
  }

  Future<List<WalletTransaction>> fetchWalletHistory(int pageKey) async {
    final access_token = await AuthService.getAuthorizationToken();
    String url =
        "${Constants.API}/get_deposit?page=${pageKey}&populate=true&paginate=15";
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-type": "application/json",
        'Authorization': 'Bearer $access_token',
      },
    );
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      print("responseee =============== ${jsonData}");
      final List<dynamic> history = jsonData["data"]["data"];
      final List<WalletTransaction> listOfTransactions =
          history.map((transaction) {
        return WalletTransaction.fromJson(transaction);
      }).toList();
      print(listOfTransactions);
      return listOfTransactions;
    } else {
      throw Exception(response.statusCode.toString());
    }
  }

  Future<String> fetchWalletAmount() async {
    final access_token = await AuthService.getAuthorizationToken();
    String url = "${Constants.API}/get_deposit?populate=true&paginate=1";
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-type": "application/json",
        'Authorization': 'Bearer $access_token',
      },
    );
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return jsonData["remaining"] != null
          ? jsonData["remaining"].toString()
          : "";
    } else {
      throw Exception(response.statusCode.toString());
    }
  }
}
