import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';

class DeliveryLocationMapScreen extends StatelessWidget {
  final LatLng deliveryLatLng;

  const DeliveryLocationMapScreen({super.key, required this.deliveryLatLng});

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      appBar:  appbar(
        orientation: orientation,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Delivery Location".tr, style: AppTextStyles.searchTextStyle),
          ],
        ),
        context: context,
        leadingWidget: Builder(
          builder: (context) => Directionality.of(context) == TextDirection.rtl
              ? backIconsRight(onPressed: () => Navigator.pop(context))
              : backIconsLeft(onPressed: () => Navigator.pop(context)),
        ),
        visibleRight: false,
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: deliveryLatLng,
          zoom: 15,
        ),
        markers: {
          Marker(
            markerId: MarkerId('delivery'),
            position: deliveryLatLng,
            infoWindow: InfoWindow(title: "Delivery Location".tr),
          ),
        },
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
      ),
    );
  }
}
