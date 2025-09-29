import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/controller/accueil_zem_controller.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/widgets/race_detail_bottom_sheet_page.dart';

class CustomRaceDetailBottomSheet extends StatelessWidget {
  final AccueilZemController controller = Get.put(AccueilZemController());
  final Function(dynamic) onDataSend;
  
  CustomRaceDetailBottomSheet({Key? key, required this.onDataSend}) : super(key: key);

  final UserSessionServiceInjected userSessionService = Get.find<UserSessionServiceInjected>();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        Get.back();
        Get.bottomSheet(
          RaceDetailBottomSheetPage(onDataSend: onDataSend),
          isScrollControlled: true,
          enableDrag: false,
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 15.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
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
                          'N° ${controller.availableRaceInfos['reference']}',
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: height * 0.01),
                Padding(
                  padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "lbl_a".tr + " " + controller.availableRaceInfos['service_duration'].toString() + "lbl_pres".tr,
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.bold),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: Row(
                                children: [
                                  controller.availableRaceInfos['user']['user_profile_image'] != null
                                      ? CircleAvatar(
                                          radius: 25,
                                          backgroundImage: NetworkImage(
                                              '$originUrl${controller.availableRaceInfos['user']['user_profile_image']}'))
                                      : CircleAvatar(
                                          radius: 25,
                                          backgroundImage: AssetImage(
                                            ImageConstant.imgUser,
                                          )),
                                  SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Obx(
                                          () => Text(
                                            '${controller.availableRaceInfos['user']['firstname']} ${controller.availableRaceInfos['user']['lastname']}',
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius:
                                          BorderRadius.circular(50)),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Expanded(
                                  child: Text(
                                      "lbl_lieu".tr + " : ${controller.availableRaceInfos.value['street']} - ${controller.availableRaceInfos.value['locality']}",
                                      style: TextStyle(
                                          color: ColorConstant.indigo300,
                                          fontWeight: FontWeight.bold)),
                                )
                              ],
                            ),
                            SizedBox(
                              height: height * 0.005,
                            ),
                            Row(
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius:
                                          BorderRadius.circular(50)),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Expanded(
                                  child: Text("lbl_latitude".tr + " : ${formatNumber(controller.availableRaceInfos['initial_latitude'], 4)}" + " , " + "lbl_longitude".tr + " : ${formatNumber(controller.availableRaceInfos['initial_longitude'], 4)}"),
                                )
                              ],
                            ),
                            SizedBox(
                              height: height * 0.015,
                            ),
                            Row(
                              children: [
                                Text(getMessageDateLabel(controller
                                    .availableRaceInfos['created_at'])),
                                SizedBox(
                                  width: 8,
                                ),
                                Container(
                                  width: 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius:
                                          BorderRadius.circular(50)),
                                ),
                                SizedBox(
                                  width: 8,
                                ),
                                Text(formatNumber(controller
                                        .availableRaceInfos['service_km'], 2) +
                                    " km"),
                              ],
                            ),
                          ],
                        ),
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgBikers1,
                        height: getVerticalSize(45),
                        width: getHorizontalSize(45),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
