import 'package:e_commerce/components/address/custom_dropdown_form_field.dart';
import 'package:e_commerce/components/checkout/addresses_radio_button.dart';
import 'package:e_commerce/components/custom_form_field.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/address/add_edit_address_screen.dart';
import 'package:e_commerce/screens/address/location_selection_screen.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

import '../../../components/error_card.dart';
import '../../../components/loading.dart';
import '../../../services/user_service.dart';
import '../../../theme/app_theme.dart';

class AddressStep extends StatefulWidget {
  final List<Address> addresses;
  final Function(Address) updateAddress;
  final Function() refresh;

  const AddressStep(
      {super.key,
      required this.updateAddress,
      required this.addresses,
      required this.refresh});

  @override
  State<AddressStep> createState() => _AddressStepState();
}

class _AddressStepState extends State<AddressStep> {
  final formKey = GlobalKey<FormState>();

  Future? _future;

  Future<List<Address>> fetchData(int pageKey) async {
    try {
      final service = UserService();
      final data = await service.fetchAddress(pageKey, false);
      return data;
    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }

  final country = ["Ethiopia"]; //Later get dropdown form api
  final city = [
    "Addis Ababa",
  ];
  String? selectedCountry;
  String? selectedCity;
  final subCityController = TextEditingController();
  final otherController = TextEditingController();
  String title = "add".tr();

  // bool awaitResponse = false;
  bool isLoading = false;

  @override
  void initState() {
    _future = fetchData(1);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: _future,
        builder: (context, AsyncSnapshot<dynamic> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Loading();
          }
          if (snapshot.hasError) {
            return Center(
                child: ErrorCard(
              errorType: snapshot.error.toString(),
              refresh: () {
                setState(() {
                  _future = fetchData(1);
                });
              },
            ));
          }
          return buildCheckout(snapshot.data as List<Address>);
        });
  }

  Widget buildCheckout(List<Address> address) {
    return Visibility(
        visible: address.length == 0,
        child: buildAddressForm(context),
        replacement: Center(
          child: ListView(
            shrinkWrap: true,
            scrollDirection: Axis.vertical,
            physics: BouncingScrollPhysics(),
            children: [
              AddressRadioButton(
                addresses: widget.addresses,
                onAddressSelected: (value) {},
                addressSelected: (value) {
                  widget.updateAddress(value);
                },
                refresh: widget.refresh,
              ),
              Divider(
                thickness: 1,
                height: 1,
                color: Colors.grey,
              ),
              shipping()
            ],
          ),
        ));
  }

  Widget shipping() {
    ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Text(
        //   'shipping_billing'.tr(),
        //   style: TextStyle(
        //     fontSize: isTablet ? 12.sp : 15.sp,
        //     fontWeight: FontWeight.bold,
        //   ),
        // ),
        TextButton(
            child: Text("add_address".tr(),
                style: TextStyle(
                    color: theme.primaryColor,
                    fontSize: isTablet ? 12.sp : 14.sp)),
            onPressed: () {
              pushNewScreenWithRouteSettings(
                context,
                settings: RouteSettings(name: '/add_edit_address'),
                screen: AddEditAddressScreen(
                  refresh: widget.refresh,
                ),
                withNavBar: false,
                pageTransitionAnimation: PageTransitionAnimation.cupertino,
              );
            })
      ],
    );
  }

  void createAddress(Address address) async {
    var response;
    final bool isTablet = ScreenUtils.isTablet(context);
    SnackBar success = SnackBar(
        content: Text(
      'create_address_successful'.tr(),
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    SnackBar failed = SnackBar(
        content: Text(
      'create_address_failed'.tr(),
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    try {
      UserService service = UserService();
      response = await service.registerAddress(address);
      // Check the response status code.
      if (response.statusCode == 200) {
        // Create address was successful.
        ScaffoldMessenger.of(context).showSnackBar(success);
        widget.refresh();
      } else {
        // The login failed.
        setState(() {
          isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(failed);
      }
    } catch (e) {
      print(e);
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(failed);
    }
    print(response);
  }

  Widget gap(BuildContext context) {
    return SizedBox(
      height: 20.h,
    );
  }

  Widget buildAddressForm(BuildContext context) {
    ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return ListView(
      shrinkWrap: true,
      physics: BouncingScrollPhysics(),
      scrollDirection: Axis.vertical,
      children: [
        Text(
          'Add your address'.tr(),
          style: TextStyle(
            fontSize: isTablet ? 12.sp : 15.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        gap(context),
        Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomDropdownFormField(
                labelText: "city".tr(),
                value: selectedCity,
                items: city,
                onChanged: (val) {
                  setState(() {
                    selectedCity = val as String;
                  });
                },
              ),
              gap(context),
              CustomFormField(
                controller: subCityController,
                name: "sub_city".tr(),
              ),
              gap(context),
              CustomFormField(
                controller: otherController,
                name: "specific_address".tr(),
                required: false,
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LocationSelectionScreen(
                        refresh: widget.refresh,
                      ),
                      settings: RouteSettings(name: '/location_selector'),
                    ),
                  );
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: theme.colorScheme.primary,
                      size: isTablet ? 18.sp : null,
                    ),
                    Text(
                      "use_location_instead".tr(),
                      style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                          color: theme.colorScheme.primary),
                    )
                  ],
                ),
              ),
              TextButton(
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      setState(() {
                        isLoading = true;
                      });
                      final address = Address(
                          type: Address.TEXT_ADDRESS,
                          country: "Ethiopia",
                          city: selectedCity!,
                          region: subCityController.text,
                          specificAddress: otherController.text);
                      print(address.country);
                      print(address.city);
                      print(address.region);
                      print(address.specificAddress);
                      createAddress(address);
                      // widget.user?.addEditAddress(address);
                      // print(widget.user?.toJson());
                    }
                  },
                  child: Visibility(
                    visible: isLoading == true,
                    child: CircularProgressIndicator(),
                    replacement: Text("_address".tr(args: [title])),
                  ))
            ],
          ),
        )
      ],
    );
  }
}
