import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:simple_ripple_animation/simple_ripple_animation.dart';
import 'package:super_tooltip/super_tooltip.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/notifications_screen/controller/notifications_controller.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/controller/accueil_zem_controller.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/widgets/race_detail_bottom_sheet_page.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/widgets/rayon_setting_bottom_sheet.dart';
import 'package:zpickup_mobile/widgets/common_switch_account.dart';
import 'package:zpickup_mobile/widgets/custom_drawer.dart';

class AcceuilZemScreen extends StatelessWidget {
  AccueilZemController controller = Get.put(AccueilZemController());
  NotificationsController notifController = Get.find<NotificationsController>();
  final UserSessionServiceInjected userSessionService =
      Get.find<UserSessionServiceInjected>();

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  AcceuilZemScreen() {
    userSessionService.fetchProfileValidationStatus();
  }

  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(6.371274272084531, 2.3920554778066268),
    zoom: 14.4746,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: CustomDrawer(),
      backgroundColor: ColorConstant.whiteA700,
      body: Container(
        height: size.height,
        width: size.width,
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            Obx(
              () => GoogleMap(
                mapType: MapType.normal,
                myLocationEnabled: true,
                myLocationButtonEnabled: false,
                initialCameraPosition: CameraPosition(
                  target: controller.currentLocation.value,
                  zoom: 18,
                  tilt: 60,
                  bearing: controller.bearing.value,
                ),
                markers: controller.accueilZemModelObj.usersMakersOnMapZem.value
                    .toSet(),
                polylines: controller.polylines.values.toSet(),
                onMapCreated: (GoogleMapController mapController) {
                  controller.googleMapController = mapController;
                  controller.startCompassTracking();
                },
                onTap: (LatLng location) {},
              ),
            ),
            Positioned(
              right: 10,
              bottom: size.height * 0.38,
              child: Obx(() => _buildSwitchAccount(controller.step_bottom_action.value)),
            ),
            userSessionService.user["race"] == null
                ? Positioned(
                    right: 10,
                    bottom: size.height * 0.26,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 5,
                            spreadRadius: 1,
                          )
                        ],
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Obx(() => Text(
                                  '${controller.searchRadius.value} km',
                                  style: TextStyle(
                                    color: ColorConstant.indigo300,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                )),
                          ),
                          IconButton(
                            icon: Icon(Icons.radar_outlined,
                                color: ColorConstant.indigo300),
                            onPressed: () {
                              Get.bottomSheet(
                                RadarSettingsBottomSheet(),
                                isScrollControlled: true,
                                isDismissible: true,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  )
                : SizedBox(),
            Positioned(
              right: 10,
              bottom: size.height * 0.18,
              // Ajustez cette valeur selon vos besoins
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 5,
                      spreadRadius: 1,
                    )
                  ],
                ),
                child: IconButton(
                  icon: Icon(Icons.my_location, color: ColorConstant.indigo300),
                  onPressed: () async {
                    Position position = await determinePosition();
                    controller.googleMapController?.animateCamera(
                      CameraUpdate.newCameraPosition(
                        CameraPosition(
                          target: LatLng(position.latitude, position.longitude),
                          zoom: 15,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Obx(() => (controller.loading_for_race.value
                ? Center(
                    child: Container(
                        height: 85,
                        width: 85,
                        padding: getPadding(
                            left: 25, top: 25, right: 25, bottom: 25),
                        child: RippleAnimation(
                          child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomImageView(
                                  imagePath: ImageConstant.imgBikers1,
                                  height: getVerticalSize(25),
                                  width: getHorizontalSize(25),
                                )
                              ]),
                          color: Colors.white.withOpacity(0),
                          delay: const Duration(milliseconds: 10),
                          repeat: true,
                          minRadius: 300,
                          ripplesCount: 6,
                          duration: const Duration(milliseconds: 6 * 300),
                        )),
                  )
                : SizedBox())),
            _buildCustomAppBar(),
            Obx(() => buildBottomAction(controller.step_bottom_action.value)),
            Obx(() => buildScanQrButton(controller.step_bottom_action.value)),
            _buildAvailableCustomersButton(),
            _buildAvailableCustomersDrawer(),
          ],
        ),
      ),
    );
  }

  _buildSwitchAccount(step) {
    dynamic views = Row();

    switch (step) {
      case "go":
        views = _buildToggleButtons();
        break;

      case "stop":
        views = SizedBox.shrink();
        break;
    }

    return views;
  }

  Widget _buildToggleButtons() {
    return CommonSwitchAccount();
  }

  Widget _buildCustomAppBar() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: size.width / 35, vertical: size.height / 15),
        child: Container(
          height: 50,
          padding: EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 5,
                  offset: Offset(0, 2),
                ),
              ],
              borderRadius: BorderRadius.circular(30)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  _scaffoldKey.currentState?.openDrawer();
                },
                child: CustomImageView(
                  svgPath: ImageConstant.imgMenu,
                  height: 13,
                  fit: BoxFit.cover,
                ),
              ),
              CustomImageView(
                imagePath: ImageConstant.imgZpickuplogo2,
                height: 20,
                fit: BoxFit.cover,
              ),
              Container(
                width: size.width * 0.2,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    (userSessionService.user['zem'] != null &&
                            userSessionService.user['zem']
                                    ['profile_validation_status'] ==
                                "rejected")
                        ? SizedBox()
                        : (userSessionService.user['zem'] != null &&
                                userSessionService.user['zem']['is_temporal'] ==
                                    true)
                            ? InkWell(
                                child: SuperTooltip(
                                  showBarrier: true,
                                  controller: controller.superTooltipcontroller,
                                  content: Text(
                                    "lbl_45_days_question1".tr +
                                        " " +
                                        getRemainingDays(userSessionService
                                            .user['zem']['expired_at']) +
                                        " " +
                                        "lbl_45_days_question2".tr,
                                    softWrap: true,
                                    style: TextStyle(
                                      color: Colors.black,
                                    ),
                                  ),
                                  child: Container(
                                    margin: EdgeInsets.only(right: 15),
                                    width: 25,
                                    height: 25,
                                    child: RippleAnimation(
                                      child: CircleAvatar(
                                        minRadius: 75,
                                        maxRadius: 75,
                                        child: Text(
                                          "${getRemainingDays(userSessionService.user['zem']['expired_at'])}",
                                          style: TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      color: ColorConstant.deepRed,
                                      delay: const Duration(milliseconds: 300),
                                      repeat: true,
                                      minRadius: 15,
                                      maxRadius: 10,
                                      ripplesCount: 6,
                                      duration:
                                          const Duration(milliseconds: 6 * 300),
                                    ),
                                  ),
                                ),
                                onTap: () async {
                                  await controller.superTooltipcontroller
                                      .showTooltip();
                                },
                              )
                            : SizedBox(),
                    Stack(
                      children: [
                        CustomImageView(
                          svgPath: ImageConstant.imgNotification,
                          height: 25,
                          fit: BoxFit.cover,
                          onTap: () {
                            Get.toNamed(AppRoutes.notificationsScreen);
                          },
                        ),
                        Obx(() {
                          bool hasUnreadNotifications = notifController
                              .notificationList
                              .any((notif) => !notif.is_read);

                          return hasUnreadNotifications
                              ? Positioned(
                                  right: 0,
                                  bottom: 12,
                                  child: Container(
                                    height: 10,
                                    width: 10,
                                    decoration: BoxDecoration(
                                        color: ColorConstant.deepRed,
                                        borderRadius:
                                            BorderRadius.circular(50)),
                                  ),
                                )
                              : SizedBox.shrink();
                        }),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWarningBar() {
    return Positioned(
      bottom: size.height / 70,
      left: 0,
      right: 0,
      child: Column(
        children: [
          Chip(
            backgroundColor: Colors.orange.withOpacity(0.8),
            avatar: CircleAvatar(
              backgroundColor: Colors.orange.withOpacity(0.8),
              child: Icon(
                Icons.add_alert,
                color: Colors.white,
              ),
            ),
            label: Text(
              'msg_text_exam_en_cours'.tr,
              textAlign: TextAlign.justify,
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'Poppins',
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRedWarningBar() {
    return Positioned(
      bottom: size.height / 70,
      left: 0,
      right: 0,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            child: Chip(
              backgroundColor: Colors.red.withOpacity(0.8),
              avatar: CircleAvatar(
                backgroundColor: Colors.red.withOpacity(0.8),
                child: Icon(
                  Icons.dangerous,
                  color: Colors.white,
                ),
              ),
              label: Text(
                'Votre compte a été rejeté par l\'administration',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Poppins',
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoButtonAction() {
    return Positioned(
      bottom: size.height / 70,
      left: 0,
      right: 0,
      child: Center(
          child: Container(
        width: 85,
        height: 85,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: GestureDetector(
            onTap: () {
              if (!controller.loading.value) {
                controller.searchOrStopButton();
              }
            },
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: !controller.loading.value
                    ? CustomImageView(
                        svgPath: ImageConstant.imgUserSearch,
                        height: getVerticalSize(25),
                        width: getHorizontalSize(25),
                      )
                    : CircularProgressIndicator(
                        color: ColorConstant.gray30001,
                      ),
              ),
            ),
          ),
        ),
      )),
    );
  }

  Widget _buildStopButtonAction() {
    return Positioned(
      bottom: size.height / 70,
      left: 0,
      right: 0,
      child: Center(
          child: Container(
        width: 85,
        height: 85,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: GestureDetector(
            onTap: () {
              if (!controller.loading.value) {
                controller.searchOrStopButton();
              }
            },
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorConstant.teal500,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: !controller.loading.value
                    ? CustomImageView(
                        svgPath: ImageConstant.imgPowerOff,
                        height: getVerticalSize(25),
                        width: getHorizontalSize(25),
                      )
                    : CircularProgressIndicator(
                        color: ColorConstant.gray30001,
                      ),
              ),
            ),
          ),
        ),
      )),
    );
  }

  Widget _buildRaceRow() {
    return Positioned(
      bottom: size.height * 0.0005,
      left: 0,
      right: 0,
      child: InkWell(
        child: Container(
          decoration: BoxDecoration(
              color: ColorConstant.indigo300,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              )),
          padding: EdgeInsets.all(8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                Icons.location_pin,
                color: Colors.white,
                size: 25,
              ),
              Text(
                'lbl_my_race_title'.tr +
                    " : " +
                    controller.raceStatus['reference'],
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20),
              ),
              badgetStatus(controller.raceStatus['status'])
            ],
          ),
        ),
        onTap: () async {
          if (userSessionService.user["race"] != null) {
            controller.availableRaceInfos.value =
                userSessionService.user["race"];

            Get.bottomSheet(
              RaceDetailBottomSheetPage(
                onDataSend: controller.updateDataWhenAcceptedRace,
              ),
              isScrollControlled: true,
              enableDrag: false,
            );
          }
        },
      ),
    );
  }

  buildScanQrButton(step) {
    dynamic views = Row();

    switch (step) {
      case "go":
        views = SizedBox.shrink();
        break;

      case "stop":
        views = _buildScanQRCodeIconButton();
        break;

      case "accepted":
        views = SizedBox.shrink();
        break;

      case "started":
        views = SizedBox.shrink();
        break;

      case "ended":
        views = SizedBox.shrink();
        break;

      case "canceled":
        views = _buildScanQRCodeIconButton();
        break;
    }

    return views;
  }

  buildBottomAction(step) {
    dynamic views = Row();
    print("step_bottom_action raction : " + step);

    // Réinitialiser le loading si la course est terminée ou annulée
    if (step == "ended" || step == "canceled") {
      controller.loading.value = false;
      controller.isSearching.value = false;
    }

    switch (step) {
      case "zem_account_warning":
        views = _buildWarningBar();
        break;

      case "zem_account_rejected":
        views = GestureDetector(
            onTap: () {
              Get.dialog(
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Material(
                            child: StatefulBuilder(
                              builder: (context, setState) {
                                return Column(
                                  children: [
                                    const SizedBox(height: 10),
                                    Text(
                                      "Votre compte transporteur a été rejeté par l'administration. Veuillez contacter le support pour plus d'informations.",
                                      maxLines: null,
                                      textAlign: TextAlign.center,
                                      style:
                                          AppStyle.txtPoppinsRegular16.copyWith(
                                        height: getVerticalSize(1.5),
                                        fontSize: 18,
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: ElevatedButton(
                                            child: Text(
                                              'lbl_text_fermer'.tr,
                                              style: TextStyle(fontSize: 17),
                                            ),
                                            style: ElevatedButton.styleFrom(
                                              minimumSize: const Size(0, 45),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                            ),
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                      ],
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                barrierDismissible: false,
              );
            },
            child: _buildRedWarningBar());
        break;

      case "go":
        views = _buildGoButtonAction();
        break;

      case "stop":
        views = _buildStopButtonAction();
        break;

      case "accepted":
        views = _buildRaceRow();
        break;

      case "started":
        views = _buildRaceRow();
        break;

      case "ended":
        views = SizedBox();
        break;

      case "canceled":
        views = SizedBox();
        break;
    }

    return views;
  }

  Widget _buildAvailableCustomersButton() {
    bool hasAcceptedRace =
        controller.userSessionServiceInjected.user['race'] != null &&
            controller.userSessionServiceInjected.user['race']['status'] !=
                'pending';

    if (hasAcceptedRace) {
      return SizedBox.shrink();
    }

    return Obx(() => controller
            .accueilZemModelObj.usersMakersOnMapZem.value.isNotEmpty
        ? Positioned(
            right: 10,
            bottom: size.height * 0.55,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 5,
                    spreadRadius: 1,
                  )
                ],
              ),
              child: IconButton(
                icon: Icon(Icons.person_search, color: ColorConstant.indigo300),
                onPressed: () {
                  controller.toggleAvailableCustomersDrawer();
                },
              ),
            ),
          )
        : SizedBox.shrink());
  }

  Widget _buildScanQRCodeIconButton() {
    return Positioned(
      left: 10,
      bottom: size.height * 0.25,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
              spreadRadius: 1,
            )
          ],
        ),
        child: IconButton(
          icon: Icon(Icons.qr_code_scanner_outlined,
              color: ColorConstant.indigo300),
          onPressed: () {
            controller.openQROrPinCodeDialog();
          },
        ),
      ),
    );
  }

  Widget _buildAvailableCustomersDrawer() {
    return Obx(() => controller.isAvailableCustomersDrawerOpen.value
        ? Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            width: size.width * 0.8,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 5,
                    spreadRadius: 1,
                  )
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: ColorConstant.indigo300,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(20),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 18),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'lbl_available_customers'.tr,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.close, color: Colors.white),
                            onPressed: () {
                              controller.toggleAvailableCustomersDrawer();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: controller
                          .accueilZemModelObj.usersMakersOnMapZem.value.length,
                      itemBuilder: (context, index) {
                        final marker = controller
                            .accueilZemModelObj.usersMakersOnMapZem.value
                            .elementAt(index);
                        final customerInfo = controller.getCustomerInfo(marker);
                        return ListTile(
                          leading: CircleAvatar(
                            radius: 25,
                            backgroundImage: customerInfo['photo'] != null
                                ? NetworkImage(customerInfo['photo'])
                                : null,
                            backgroundColor: ColorConstant.indigo300,
                            child: customerInfo['photo'] == null
                                ? Text(
                                    '${index + 1}',
                                    style: TextStyle(color: Colors.white),
                                  )
                                : null,
                          ),
                          title: Text(customerInfo['name'] ?? ''),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  '${customerInfo['distance'].toStringAsFixed(2)} km'),
                              Text('${customerInfo['duration']} min'),
                            ],
                          ),
                          onTap: () {
                            controller.zoomToCustomer(marker);
                            controller.toggleAvailableCustomersDrawer();
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          )
        : SizedBox());
  }
}
