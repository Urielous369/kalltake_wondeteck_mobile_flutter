import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/core/utils/responsive_layout.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/race_history_screen/controller/race_history_controller.dart';
import 'package:zpickup_mobile/presentation/race_history_screen/widgets/infos_bonus_calculate_page.dart';

class RaceDetailBottomSheetPage extends StatelessWidget {
  RaceHistoryController controller = Get.put(RaceHistoryController());
  dynamic race;
  RaceDetailBottomSheetPage({required this.race});
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');


  @override
  Widget build(BuildContext context) {
    print("RaceDetailBottomSheetPage : "+race['zem'].toString());


    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: height * 0.05,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: ColorConstant.indigo300,
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(12),
                      topLeft: Radius.circular(12))),
              child: Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Row(
                  children: [
                    CustomImageView(
                      svgPath: ImageConstant.imgArrowleftWhiteA700,
                      height: getVerticalSize(25),
                      width: getHorizontalSize(25),
                      onTap: () {
                        Get.back();
                      },
                    ),
                    SizedBox(
                      width: ResponsiveLayout.isLandscape(context)
                          ? width * 0.1
                          : width * 0.2,
                    ),
                    Row(
                      children: [
                        Text(
                          'lbl_race_title'.tr,
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: Colors.white),
                        ),
                        SizedBox(
                          width: width * 0.03,
                        ),
                        Text(
                          'N° ${race['reference']}',
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(left: 10, right: 10, top: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      /*Text(
                        "lbl_zpickup_zem".tr + " ",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15.0,
                            fontWeight: FontWeight.normal),
                      ),
                      Text(
                        " · ",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15.0,
                            fontWeight: FontWeight.normal),
                      ),*/
                      Text(
                        getFormattedDate(race["created_at"]),
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15.0,
                            fontWeight: FontWeight.normal),
                      ),
                      Text(
                        " · ",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15.0,
                            fontWeight: FontWeight.normal),
                      ),
                      Text(
                        getFormattedTime(race["created_at"]),
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15.0,
                            fontWeight: FontWeight.normal),
                      ),
                    ],
                  ),
                  Text(
                    race["customer_bonus"].toString() + " XOF",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 35.0,
                        fontWeight: FontWeight.bold),
                  ),
                  Container(
                    width: size.width,
                    height: size.height * 0.2,
                    child: Obx(
                      () => GoogleMap(
                        mapType: MapType.normal,
                        initialCameraPosition: CameraPosition(
                          target: LatLng(race["latitude_start"],race["longitude_start"]),
                          zoom: 13,
                          tilt: 60,
                        ),
                        polylines: controller.polylines.values.toSet(),
                        markers: controller.markers.value.toSet(),
                        onMapCreated: (GoogleMapController mapController) {
                          controller.googleMapController = mapController;
                          controller.getDirections(LatLng(race["latitude_start"],race["longitude_start"]),LatLng(race["latitude_end"],race["longitude_end"]));
                          controller.updateDataWhenAcceptedRace(race);
                        },
                        onTap: (LatLng location) {},
                      ),
                    ),
                  ),

                  SizedBox(
                    height: 15,
                  ),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            "lbl_duree".tr,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 18.0,
                                fontWeight: FontWeight.normal),
                          ),
                          Text(
                            timeBetween(race["started_at"], race["ended_at"]),
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      SizedBox(
                        width: size.width * 0.1,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            "lbl_distance".tr,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 18.0,
                                fontWeight: FontWeight.normal),
                          ),
                          Text(
                            formatNumber(race["distance_traveled"], 2) + " km",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Container(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.accessibility,
                              size: 20,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              race["street_start"].toString() +
                                  " · " +
                                  race["locality_start"].toString() +
                                  " · " +
                                  race["country_start"].toString() +
                                  " (" +
                                  getFormattedTime(race["started_at"]) +
                                  ")",
                              style: TextStyle(
                                  color: ColorConstant.indigo300,
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.normal),
                            )
                          ],
                        ),
                        Container(
                          margin: EdgeInsets.only(left: 8),
                          width: 3,
                          height: 15,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.black,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.home,
                              size: 20,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              race["street_end"].toString() +
                                  " · " +
                                  race["locality_end"].toString() +
                                  " · " +
                                  race["country_end"].toString() +
                                  " (" +
                                  getFormattedTime(race["ended_at"]) +
                                  ")",
                              style: TextStyle(
                                  color: ColorConstant.indigo300,
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.normal),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Container(
                    decoration: BoxDecoration(
                        color: ColorConstant.indigo300,
                       ),
                    padding: EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'lbl_info_conducteur'.tr,
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Row(
                      children: [
                        CircleAvatar(
                            radius: 25,
                            backgroundImage: NetworkImage(
                                '$originUrl${race['zem']['zem_profile_image']}')),
                        SizedBox(width: 16),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${race['zem']['user']['firstname']} ${race['zem']['user']['lastname']}',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    '${'lbl_text_plaque'.tr}: ${race['zem']['number_plate']}',
                                    style: TextStyle(
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),

                  Text(
                    "lbl_gains".tr,
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 25.0,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "lbl_bonus_per_km".tr,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15.0,
                            fontWeight: FontWeight.normal),
                      ),
                      Text(
                        formatNumber(
                                (race["amount_per_km"] *
                                    (race["customer_percent"] / 100)),
                                2) +
                            " XOF",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15.0,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "lbl_calcule".tr,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15.0,
                            fontWeight: FontWeight.normal),
                      ),
                      Text(
                        formatNumber(
                                (race["amount_per_km"] *
                                    (race["customer_percent"] / 100)),
                                2) +
                            " XOF x " +
                            formatNumber(race["distance_traveled"], 2) +
                            " km",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15.0,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 7,
                  ),
                  Container(
                    margin: EdgeInsets.only(bottom: 5),
                    width: size.width,
                    height: 2,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.black,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "lbl_bonus".tr,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15.0,
                            fontWeight: FontWeight.normal),
                      ),
                      Text(
                        race["customer_bonus"].toString() + " XOF",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15.0,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 5),
                    width: size.width,
                    height: 2,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(
                        () => InfosBonusCalculatePage(),
                        transition: Transition.rightToLeft,
                        duration: Duration(milliseconds: 300),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      color: ColorConstant.indigo300.withOpacity(0.3),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "lbl_no_more".tr,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 15.0,
                                fontWeight: FontWeight.bold),
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: height * 0.05,
            ),
          ],
        ),
      ),
    );
  }
}
