import 'dart:async';

import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/screens/address/save_location_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class LocationSelectionScreen extends StatefulWidget {
  final Address? address;
  final Function() refresh;

  const LocationSelectionScreen(
      {super.key, this.address, required this.refresh});

  @override
  State<LocationSelectionScreen> createState() =>
      _LocationSelectionScreenState();
}

class _LocationSelectionScreenState extends State<LocationSelectionScreen> {
  static late final LatLng _kMapCenter =
      LatLng(9.020815310608812, 38.753078374068046);

  static final CameraPosition _kInitialPosition =
      CameraPosition(target: _kMapCenter, zoom: 11.0, tilt: 0, bearing: 0);

  final Completer<GoogleMapController> mapController =
      Completer<GoogleMapController>();

  bool isLocating = true;

  LatLng markerPosition = _kMapCenter;

  late CameraPosition? _kInitialPositionEditing = null;

  @override
  void initState() {
    if (widget.address != null) {
      _kInitialPositionEditing = CameraPosition(
          target: widget.address!.latLng!, zoom: 11.0, tilt: 0, bearing: 0);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBar(
        title: "Address",
        hasMainIcons: false,
      ),
      body: SafeArea(
          child: Container(
        child: Stack(children: [
          GoogleMap(
            initialCameraPosition:
                _kInitialPositionEditing ?? _kInitialPosition,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            markers: _createMarker(),
            onMapCreated: (GoogleMapController controller) {
              mapController.complete(controller);
              if (widget.address == null) {
                _currentLocation();
              } else {
                if (mounted) {
                  _editingLocation();
                }
              }
            },
            onCameraMove: (CameraPosition position) {
              setState(() {
                markerPosition = position.target;
              });
            },
          ),
          Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.only(bottom: 15.h),
                child: Button(
                  text: "select_location".tr(),
                  enabled: !isLocating,
                  press: () {
                    widget.address?.latLng = markerPosition;
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SaveLocationScreen(
                          refresh: widget.refresh,
                          address: widget.address ??
                              Address(
                                latLng: markerPosition,
                                type: Address.MAP_LOCATION,
                              ),
                        ),
                        settings: RouteSettings(name: '/save_location_screen'),
                      ),
                    );
                  },
                ),
              ))
        ]),
      )),
    );
  }

  void _currentLocation() async {
    Location location = new Location();

    bool _serviceEnabled;
    PermissionStatus _permissionGranted;
    LocationData _locationData;

    _serviceEnabled = await location.serviceEnabled();
    if (!_serviceEnabled) {
      _serviceEnabled = await location.requestService();
      if (!_serviceEnabled) {
        return;
      }
    }

    _permissionGranted = await location.hasPermission();
    if (_permissionGranted == PermissionStatus.denied) {
      _permissionGranted = await location.requestPermission();
      if (_permissionGranted != PermissionStatus.granted) {
        return;
      }
    }

    _locationData = await location.getLocation();
    if (_locationData.latitude == null || _locationData.longitude == null)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to get current location')),
      );

    mapController.future.then((controller) {
      controller.animateCamera(CameraUpdate.newCameraPosition(
        CameraPosition(
          bearing: 0,
          target: LatLng(_locationData.latitude!, _locationData.longitude!),
          zoom: 17.0,
        ),
      ));
    });
    setState(() {
      isLocating = false;
    });
  }

  void _editingLocation() async {
    try {
      print("hereeeeeeeeeeeeeeeeeeeeee =====================");
      mapController.future.then((controller) {
        controller.animateCamera(CameraUpdate.newCameraPosition(
          CameraPosition(
            bearing: 0,
            target: widget.address!.latLng!,
            zoom: 17.0,
          ),
        ));
      });
      print("hereeeeeeeeeeeeeeeeeeeeee +===========+++++++++++++++++++++++");
      setState(() {
        isLocating = false;
      });
    } catch (error) {
      print(error);
    }
  }

  Set<Marker> _createMarker() {
    return {
      Marker(
        markerId: MarkerId("selected_location"),
        position: markerPosition,
      ),
    };
  }

  @override
  void dispose() {
    mapController.future.then((controller) {
      controller.dispose();
    });
    super.dispose();
  }
}
