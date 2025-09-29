import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:simple_ripple_animation/simple_ripple_animation.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/connexion_screen/widgets/change_password_bottom_sheet.dart';
import 'package:zpickup_mobile/presentation/infos_screen/controller/infos_controller.dart';
import 'package:zpickup_mobile/presentation/notifications_screen/controller/notifications_controller.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';
import 'package:zpickup_mobile/widgets/common_switch_account.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';
import 'package:zpickup_mobile/widgets/custom_drawer.dart';

import 'controller/accueil_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';

class AccueilScreen extends StatelessWidget {
  AccueilController controller = Get.find<AccueilController>();
  ProfilController controller_race = Get.put(ProfilController());
  NotificationsController notifController = Get.find<NotificationsController>();

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.checkFirstTimeAccess();
    });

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
                // initialCameraPosition: controller.kGooglePlex.value,
                initialCameraPosition: CameraPosition(
                  target: controller.currentLocation.value,
                  zoom: 18,
                  tilt: 60,
                  bearing: controller.bearing.value,
                ),
                markers: controller.accueilModelObj.markers.value.toSet(),
                polylines: controller.polylines.values.toSet(),
                onMapCreated: (GoogleMapController mapController) {
                  controller.googleMapController = mapController;
                  controller.startCompassTracking();
                },
                //  onTap: (LatLng location) {},
              ),
            ),
            Positioned(
              right: 10,
              bottom: size.height * 0.18,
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
            Obx(() => buildShowQRCode(controller.step_bottom_action.value)),
            Obx(() => _buildSwitchAccount(controller.step_bottom_action.value)),
            Obx(() => buildShowUpdateView(controller.step_bottom_action.value)),
            _buildAvailableDriversButton(),
            _buildAvailableDriversDrawer(),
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
                  )),
              CustomImageView(
                imagePath: ImageConstant.imgZpickuplogo2,
                height: 23,
                fit: BoxFit.cover,
              ),
              Stack(
                children: [
                  InkWell(
                    onTap: () {
                      Get.toNamed(AppRoutes.notificationsScreen);
                    },
                    child: CustomImageView(
                      svgPath: ImageConstant.imgNotification,
                      height: 18,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Obx(() {
                    bool hasUnreadNotifications = notifController
                        .notificationList
                        .any((notif) => !notif.is_read);

                    return hasUnreadNotifications
                        ? Positioned(
                            right: 0,
                            bottom: 11,
                            child: Container(
                              height: 8,
                              width: 8,
                              decoration: BoxDecoration(
                                  color: ColorConstant.deepRed,
                                  borderRadius: BorderRadius.circular(50)),
                            ),
                          )
                        : SizedBox.shrink();
                  }),
                ],
              ),
            ],
          ),
        ),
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
            onTap: () async {
              if (!controller.loading.value) {
                controller.toggleGoStop();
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
                    ? Text(
                        'lbl_race_go'.tr,
                        style: TextStyle(
                          color: Colors.white, // Texte grisé aussi
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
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
              controller.toggleGoStop();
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
                    ? Text(
                        'lbl_race_stop'.tr,
                        style: TextStyle(
                          color: Colors.white, // Texte grisé aussi
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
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
                Icons.location_on_rounded,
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
        onTap: () {
          controller.onMarkerTapped(LatLng(
              controller.zem_accepted["service_latitude"],
              controller.zem_accepted["service_longitude"]));
        },
      ),
    );
  }

  buildShowUpdateView(step) {

    dynamic views = Row();

    switch (step) {
      case "accepted":
        views = _buildUpdateRaceView();
        break;

      case "started":
        views = _buildUpdateRaceView();
        break;

      case "ended":
        views = SizedBox.shrink();
        break;
    }
    return views;
  }

  buildShowQRCode(step) {
    dynamic views = Row();

    switch (step) {
      case "go":
        views = SizedBox.shrink();
        break;

      case "stop":
        views = _buildQRCodeIconButton();
        break;

      case "accepted":
        views = SizedBox.shrink();
        break;

      case "ended":
        views = SizedBox.shrink();
        break;

      case "canceled":
        views = _buildQRCodeIconButton();
        break;
    }

    return views;
  }

  buildBottomAction(step) {
    dynamic views = Row();

    switch (step) {
      case "go":
        views = _buildGoButtonAction();
        break;

      case "stop":
        views = _buildStopButtonAction();
        break;

      case "accepted":
        views = _buildRaceRow();
        break;

      case "stopped":
        views = _buildGoButtonAction();
        break;

      case "canceled":
        views = _buildGoButtonAction();
        break;
    }

    return views;
  }

  Widget _buildAvailableDriversButton() {
    // Vérifier si une course est acceptée
    bool hasAcceptedRace =
        controller.userSessionServiceInjected.user['race'] != null &&
            controller.userSessionServiceInjected.user['race']['status'] !=
                'pending';

    // Ne pas afficher le bouton si une course est acceptée
    if (hasAcceptedRace) {
      return SizedBox.shrink();
    }

    return Obx(() => controller.accueilModelObj.markers.value.isNotEmpty
        ? Positioned(
            right: 10,
            bottom: size.height * 0.45,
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
                icon:
                    Icon(Icons.directions_bike, color: ColorConstant.indigo300),
                onPressed: () {
                  controller.toggleAvailableDriversDrawer();
                },
              ),
            ),
          )
        : SizedBox.shrink());
  }

  Widget _buildUpdateRaceView() {
    return Positioned(
      right: 10,
      bottom: size.height / 3,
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
        child: Obx(() => controller.loading_for_race.value
            ? Padding(
          padding: EdgeInsets.all(8),
          child: CircularProgressIndicator(
            color: ColorConstant.indigo300,
            strokeWidth: 2,
          ),
        )
            : IconButton(
          icon: Icon(Icons.refresh, color: ColorConstant.indigo300),
          onPressed: () {
            controller.refreshRaceView();
          },
        ),
        ),
      ),
    );
  }

  Widget _buildQRCodeIconButton() {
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
            icon:
                Icon(Icons.qr_code_2_outlined, color: ColorConstant.indigo300),
            onPressed: () {
              controller.showQRCodeStartBottomSheet(
                  controller.userSessionServiceInjected.user['race']
                      ['qrcode_start'],
                  controller.userSessionServiceInjected.user['race']
                      ['race_pin_code']);
            },
          ),
        ));
  }

  Widget _buildAvailableDriversDrawer() {
    return Obx(() => controller.isAvailableDriversDrawerOpen.value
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
                            'lbl_available_drivers'.tr,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.close, color: Colors.white),
                            onPressed: () {
                              controller.toggleAvailableDriversDrawer();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount:
                          controller.accueilModelObj.markers.value.length,
                      itemBuilder: (context, index) {
                        final marker = controller.accueilModelObj.markers.value
                            .elementAt(index);
                        final driverInfo = controller.getDriverInfo(marker);
                        return ListTile(
                          leading: CircleAvatar(
                            radius: 25,
                            backgroundImage: driverInfo['photo'] != null
                                ? NetworkImage(driverInfo['photo'])
                                : null,
                            backgroundColor: ColorConstant.indigo300,
                            child: driverInfo['photo'] == null
                                ? Text(
                                    '${index + 1}',
                                    style: TextStyle(color: Colors.white),
                                  )
                                : null,
                          ),
                          title: Text(driverInfo['name'] ?? ''),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  '${driverInfo['distance'].toStringAsFixed(2)} km'),
                              Text('${driverInfo['duration']} min'),
                            ],
                          ),
                          onTap: () {
                            controller.zoomToDriver(marker);
                            controller.toggleAvailableDriversDrawer();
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
