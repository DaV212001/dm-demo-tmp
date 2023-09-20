import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/custom_dropdown_form_field.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  final formKey = GlobalKey<FormState>();

  final country = ["Ethiopia", "Kenya", "Somaliland", "Eritrea"];//Later get dropdown form api
  String? selectedCountry;
  final city = ["Addis Ababa", "Nairobi", "Hargeisa", "Asmara"];
  String? selectedCity;
  final subCityController = TextEditingController();
  final physicalAddressController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: const Text("Add Address",style: TextStyle(color: AppColors.primary),),
            leading: BackButton(
              onPressed: (){
                Navigator.of(context).pop();
              },
              color: AppColors.primary,
            )
        ),
        body: SingleChildScrollView(
          child: SafeArea(
            child: Container(
              padding: const EdgeInsets.only(left: 40, right: 40, top: 30),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomDropdownFormField(
                      labelText: "Country",
                      value: selectedCountry,
                      items: country,
                      onChanged: (val) {
                        setState(() {
                          selectedCountry = val as String;
                        });
                      },
                    ),
                    const SizedBox(height: 10,),
                    CustomDropdownFormField(
                      labelText: "City",
                      value: selectedCity,
                      items: city,
                      onChanged: (val) {
                        setState(() {
                          selectedCity = val as String;
                        });
                      },
                    ),
                    Button(
                      press: () async {
                        if (formKey.currentState!.validate()) {

                        }
                      },
                      text: 'Signup',
                    )
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
