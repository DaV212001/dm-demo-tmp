import 'package:e_commerce/components/address/address_card.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/address/add_edit_address_screen.dart';
import 'package:e_commerce/screens/address/location_selection_screen.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final user = User(
    //later get current user
    id: 1,
    firstName: "John",
    lastName: "Doe",
    addresses: [
      Address(
        type: Address.TEXT_ADDRESS,
        id: 1,
        country: "United States",
        city: "New York",
        subCity: "Manhattan",
        woreda: "Midtown",
        other: "1234 Elm Street",
      ),
      Address(
        type: Address.TEXT_ADDRESS,
        id: 2,
        country: "United States",
        city: "Los Angeles",
        subCity: "Downtown",
        woreda: "Main Street",
        other: "Apt 567",
      ),
      Address(
        type: Address.MAP_LOCATION,
        id: 3,
        name: "Home",
        latLng: LatLng(8.974355921580651, 38.724621310830116),
      ),
      Address(
        type: Address.MAP_LOCATION,
        id: 4,
        name: "Work",
        description: "Around the building in front of lafto mall",
        latLng: LatLng(8.988363885405334, 38.72336603701115),
      ),
      Address(
        type: Address.MAP_LOCATION,
        id: 5,
        name: "School",
        latLng: LatLng(8.952035583445387, 38.71237266808748),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final double screenWidth = ScreenUtils.width(context);
    final double desiredItemWidth =
        ScreenUtils.isTablet(context) ? 380 : screenWidth - 20;
    final double desiredItemHeight = ScreenUtils.isTablet(context) ? 140 : 150;
    final int crossAxisCount = (screenWidth / desiredItemWidth).floor();
    final double childAspectRatio = desiredItemWidth / desiredItemHeight;
    final ThemeData theme = Theme.of(context);
    return Scaffold(
        appBar: MainAppBar(
          title: "your_addresses".tr(),
          specialAction: [
            IconButton(
              onPressed: () {
                pushNewScreenWithRouteSettings(
                  context,
                  settings: RouteSettings(name: '/add_edit_address'),
                  screen: AddEditAddressScreen(),
                  withNavBar: false,
                  pageTransitionAnimation: PageTransitionAnimation.cupertino,
                );
              },
              icon: Icon(
                Icons.add,
                color: theme.primaryColor,
              ),
            )
          ],
        ),
        body: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: childAspectRatio,
          ),
          itemCount: user.addresses?.length ?? 0,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.all(ScreenUtils.isTablet(context) ? 10 : 5),
              child: AddressCard(
                address: user.addresses![index],
                onTapEdit: () {
                  if (user.addresses![index].type == Address.TEXT_ADDRESS) {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AddEditAddressScreen(
                              user: user, address: user.addresses![index]),
                        ));
                  } else {
                    pushNewScreenWithRouteSettings(
                      context,
                      settings: RouteSettings(name: '/location_selector'),
                      screen: LocationSelectionScreen(
                          address: user.addresses![index]),
                      withNavBar: false,
                      pageTransitionAnimation:
                          PageTransitionAnimation.cupertino,
                    );
                  }
                },
                onTapRemove: () {
                  setState(() {
                    user.removeAddress(index);
                  });
                },
              ),
            );
          },
        ));
  }
}
