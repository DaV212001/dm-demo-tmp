import 'package:e_commerce/models/Person.dart';
import 'package:e_commerce/screens/login%20pages/signup1.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/components/Button.dart';
import 'package:http/http.dart' as http;

class SignupPage0 extends StatefulWidget {
  const SignupPage0({super.key});

  @override
  State<SignupPage0> createState() => _SignupPage0State();
}

Future<Person?> submitData(String first_name, String last_name,
    String email, String password,String phone_number,
    String country, String city)async{
    var response =
    await http.post(Uri.https("reqres.in","api/users"),body:{
    "firstName": first_name,"firstName":last_name,
      "email":email, "password": password,"phoneNumber": phone_number,
        "country": country, "city":city
    });
    var data =response.body;
    print(data);

    print("success 201 0");
    if(response.statusCode == 201){
      print(201);
      String responseString = response.body;
      print("success 201 1");
     personFromJson(responseString);
      print("success 201 2");
    }else return null;

}
class _SignupPage0State extends State<SignupPage0> {
  _SignupPage0State(){
    this.selectedCountry = country[0];
    this.selectedCity = city[0];
  }
  late Person personModel;
  final emailController = TextEditingController();
  final phonenumberController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  //key for form
  bool passwordToogle= true;

  final country=["Ethiopia","Kenya","Somaliland","Eritrea"];
  String selectedCountry = "";
  final city=["Ethiopia","Kenya","Somaliland","Eritrea"];
  String selectedCity = "";


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        backgroundColor: Color(0xFFffffff),
        body:ListView(
          scrollDirection: Axis.vertical,
          children: [
            Container(
                padding: const EdgeInsets.only(left: 40, right: 40),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Expanded(
                              child:  TextFormField(
                                keyboardType: TextInputType.emailAddress,
                                controller: firstNameController,
                                decoration: InputDecoration(
                                  labelText: "Fisrt Name",
                                  border: OutlineInputBorder(),
                                  prefixIcon: Icon(Icons.person),

                                ),
                                validator: (value){
                                  bool emailValid = RegExp(r'^[a-z A-Z]+$').hasMatch(value!);

                                  if(value!.isEmpty){
                                    return "First Name is required";
                                  }
                                  else if(!emailValid){
                                    return "Enter Valid First Name";
                                  }
                                },
                              )
                          ),SizedBox(width: 10,),
                          Expanded(
                              child: TextFormField(
                                keyboardType: TextInputType.emailAddress,
                                controller: lastNameController,
                                decoration: InputDecoration(
                                  labelText: "Last Name",
                                  border: OutlineInputBorder(),
                                  prefixIcon: Icon(Icons.person),

                                ),
                                validator: (value){
                                  bool emailValid = RegExp(r'^[a-z A-Z]+$').hasMatch(value!);

                                  if(value!.isEmpty){
                                    return "Last Name is required";
                                  }
                                  else if(!emailValid){
                                    return "Enter Valid Last Name";
                                  }
                                },
                              ))
                        ],
                      ),
                      SizedBox(height: 20,),
                      TextFormField(
                          keyboardType: TextInputType.emailAddress,
                          controller: emailController,
                          decoration: InputDecoration(
                            labelText: "Email",
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.email),

                          ),
                          validator: (value){
                            bool emailValid = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}').hasMatch(value!);

                            if(value!.isEmpty){
                              return "Email is required";
                            }
                            else if(!emailValid){
                              return "Enter Valid Email";
                            }
                          }
                      ),
                      SizedBox(height: 20,),
                      TextFormField(

                          keyboardType: TextInputType.emailAddress,
                          controller: phonenumberController,
                          decoration: InputDecoration(
                            labelText: "Phone number",
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.phone),
                          ),
                          validator: (value){


                            if(value!.isEmpty){
                              return "Phone number is required";
                            }

                          }
                      ),
                      const SizedBox(height:20),
                      Row(
                        children: [
                          Expanded(child: DropdownButtonFormField(

                            decoration: InputDecoration(
                                labelText: "Country"
                            ),
                            value: selectedCountry,

                            items: country.map((val){
                              return DropdownMenuItem(child: Text(val), value: val,);
                            }).toList(),
                            onChanged: (val){
                              setState(() {
                                selectedCountry = val as String;
                              });
                            },
                            dropdownColor: Colors.lightBlue,
                            iconSize: 34,
                            iconEnabledColor: Colors.red,
                            isExpanded: true,
                          ),)
                        ],
                      ),Row(
                        children: [
                          Expanded(child: DropdownButtonFormField(
                            decoration: InputDecoration(
                                labelText: "City"
                            ),
                            value: selectedCountry,
                            items: country.map((val){
                              return DropdownMenuItem(child: Text(val), value: val,);
                            }).toList(),
                            onChanged: (val){
                              setState(() {
                                selectedCountry = val as String;
                              });
                            },
                            dropdownColor: Colors.lightBlue,
                            iconSize: 34,
                            iconEnabledColor: Colors.red,
                            isExpanded: true,
                          ),

                          )
                        ],
                      ),
                      Button(press: () async {
                        if(formKey.currentState!.validate()){

                        String firstName = firstNameController.text;
                        String lastName = lastNameController.text;
                        String email = emailController.text;
                        String phoneNumber = phonenumberController.text;
                        String password = "pass";
                        String country = selectedCountry;
                        String city = selectedCity;
                        print('success0');
                        Person? person =
                        await submitData(firstName, lastName, email, password, phoneNumber,country,city);
                        print('success1');
                        setState(() {
                          print('success2');
                          personModel = person!;
                          print('success3');
                        });
                        print('success4');
                          Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => SignupPage1()));
                          //Logging in code

                        }
                      },text: 'Login',)

                    ],
                  ),
                )

            )
          ],
        )
    );
  }
}
