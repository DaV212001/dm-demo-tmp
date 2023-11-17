import 'package:e_commerce/components/address/address_card.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/address/add_edit_address_screen.dart';
import 'package:e_commerce/screens/address/location_selection_screen.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  // Future<List<AddressSe>> fetchData(int id, int pageKey) async {
  //   try {
  //     final service = ItemService();
  //     final data = await service.fetchItemsForSubSubcategory(id, pageKey);
  //     return data;
  //   } catch (error) {
  //     print('Error: $error');
  //     rethrow;
  //   }
  // }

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
    final ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    final double desiredItemWidth = isTablet ? 200.w : 400.w;
    final double desiredItemHeight = isTablet ? 150.h : 160.h;
    final int crossAxisCount =
        (ScreenUtils.width(context) / desiredItemWidth).floor();
    final double childAspectRatio = desiredItemWidth / desiredItemHeight;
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
              iconSize: isTablet ? 20.sp : 30.sp,
              icon: Icon(
                Icons.add,
                color: theme.primaryColor,

              ),
            ),
            SizedBox(width: isTablet ? 5.w : null)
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
              padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 5.w),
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
