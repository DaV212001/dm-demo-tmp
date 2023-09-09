import 'package:e_commerce/models/user.dart';
import 'package:http/http.dart' as http;

class UserService{

  Future<User?> submitData(
      String firstName,
      String lastName,
      String email,
      String password,
      String phoneNumber,
      String country,
      String city,
      ) async {
    var response = await http.post(
      Uri.https("reqres.in", "api/users"),
      body: {
        "firstName": firstName,
        "lastName": lastName, // Corrected field name
        "email": email,
        "password": password,
        "phoneNumber": phoneNumber,
        "country": country,
        "city": city,
        "profilePictureUrl": ""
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