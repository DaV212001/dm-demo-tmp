import 'package:e_commerce/models/user.dart';
import 'package:http/http.dart' as http;

class UserService{

  Future<User?> submitData(
      String first_name,
      String last_name,
      String email,
      String password,
      String phone_number,
      String country,
      String city,
      String profile_picture_url
      ) async {
    var response = await http.post(
      Uri.https("reqres.in", "api/users"),
      body: {
        "first_name": first_name,
        "last_name": last_name, // Corrected field name
        "email": email,
        "password": password,
        "phone_number": phone_number,
        "country": country,
        "city": city,
        "profile_picture_url":profile_picture_url
      },
    );

    var data = response.body;
    print("=================================================$data=============================================================================");


    if (response.statusCode == 201) {
      String responseString = response.body;
      return personFromJson(responseString);
    } else {
      return null;
    }
  }


}