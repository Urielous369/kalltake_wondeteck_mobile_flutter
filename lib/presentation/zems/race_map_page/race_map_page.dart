import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/image_constant.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/presentation/zems/race_map_page/controller/race_map_controller.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';

class RaceMapPage extends StatefulWidget {
  dynamic race;
  RaceMapPage({required this.race});

  @override
  State<RaceMapPage> createState() => _RaceMapPageState();
}

class _RaceMapPageState extends State<RaceMapPage> {
  RaceMapController controller = RaceMapController();

  BitmapDescriptor zemIcon = BitmapDescriptor.defaultMarker;

  BitmapDescriptor customerIcon = BitmapDescriptor.defaultMarker;

  void setCustomMarkerIcon() async {
    zemIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(
          size: Size(48, 48)), // Taille personnalisée pour l'icône
      'assets/images/zem_icon.png',
    );

    customerIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(
          size: Size(48, 48)), // Taille personnalisée pour l'icône
      'assets/images/customer_icon.png',
    );

    setState(() {}); // Mettre à jour l'interface après avoir chargé les icônes
  }

  void openGoogleMaps(double latitude, double longitude) async {
    final url = Uri.parse(
        'google.navigation:q=$latitude,$longitude'); // URL pour Google Maps
    if (await canLaunchUrl(url)) {
      await launchUrl(url); // Ouvrir Google Maps
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    setCustomMarkerIcon(); // Charger les icônes ici
  }

  @override
  Widget build(BuildContext context) {
    controller.initializePositions(widget.race);
    return Scaffold(
      /*appBar: AppBar(
        scrolledUnderElevation: 0.0,
        title: AppbarTitle(text: "Trajet"),
        backgroundColor: ColorConstant.indigo30019,
        elevation: 0,
        centerTitle: true,
        leading: AppbarImage(
            height: getVerticalSize(12.00),
            width: getHorizontalSize(18.00),
            svgPath: ImageConstant.imgArrowleft,
            margin: getMargin(left: 29, top: 22, bottom: 21),
            onTap: () => Get.back()),
        leadingWidth: 47,
      ),*/
      body: Stack(
        children: [
          Obx(() => GoogleMap(
                initialCameraPosition: controller.kGooglePlex.value,
                onMapCreated: controller.onMapCreated,
                markers: controller.markers.value.values.toSet(),
                polylines: {
                  if (controller.routePoints.isNotEmpty)
                    Polyline(
                      polylineId: PolylineId('route'),
                      color: Colors.blue,
                      width: 5,
                      points: controller.routePoints.toList(),
                    ),
                  if (controller.traveledPoints.isNotEmpty)
                    Polyline(
                      polylineId: PolylineId('traveled'),
                      color: Colors.grey,
                      width: 5,
                      points: controller.traveledPoints.toList(),
                    ),
                },
                zoomControlsEnabled: false,
                mapToolbarEnabled: false,
                myLocationButtonEnabled: false,
              )),
          Positioned(
            bottom: 16,
            right: 16,
            child: FloatingActionButton(
              onPressed: () {
                double latitude = this.widget.race['initial_latitude'];
                double longitude = this.widget.race['initial_longitude'];
                openGoogleMaps(latitude, longitude);
              },
              child: Icon(
                Icons.directions,
                color: ColorConstant.indigo300,
              ),
              backgroundColor: ColorConstant.whiteA700,
            ),
          ),
          Positioned(
            top: 16,
            left: 16,
            child: Obx(
              () => controller.currentAddress.isNotEmpty
                  ? Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        controller.currentAddress.value,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  : SizedBox(),
            ),
          ),
        ],
      ),
    );
  }
}
