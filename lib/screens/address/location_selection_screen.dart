import 'dart:async';

import 'package:e_commerce/components/main_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class LocationSelectionScreen extends StatefulWidget {
  const LocationSelectionScreen({super.key});

  @override
  State<LocationSelectionScreen> createState() =>
      _LocationSelectionScreenState();
}

class _LocationSelectionScreenState extends State<LocationSelectionScreen> {
  static final LatLng _kMapCenter =
      LatLng(9.020815310608812, 38.753078374068046);

  static final CameraPosition _kInitialPosition =
      CameraPosition(target: _kMapCenter, zoom: 11.0, tilt: 0, bearing: 0);

  final Completer<GoogleMapController> mapController =
      Completer<GoogleMapController>();

  bool isLocating = true;

  LatLng markerPosition = _kMapCenter;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: MainAppBar(
        title: "Address",
        hasMainIcons: false,
      ),
      body: SafeArea(
          child: SizedBox(
        width: double.infinity,
        child: GoogleMap(
          initialCameraPosition: _kInitialPosition,
          myLocationEnabled: true,
          myLocationButtonEnabled: true,
          markers: _createMarker(),
          onMapCreated: (GoogleMapController controller) {
            mapController.complete(controller);
            _currentLocation();
          },
          onCameraMove: (CameraPosition position) {
            setState(() {
              markerPosition = position.target;
            });
          },
        ),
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
    if(_locationData.latitude == null || _locationData.longitude == null)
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

  Set<Marker> _createMarker() {
    return {
      Marker(
        markerId: MarkerId("selected_location"),
        position: markerPosition,
      ),
    };
  }

}
