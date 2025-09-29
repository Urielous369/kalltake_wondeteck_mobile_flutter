import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter_compass/flutter_compass.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:pinput/pinput.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/models/accueil_model.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/widgets/circle_maker_painter.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/widgets/custom_zem_details_bottom_sheet.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/widgets/qr_code_end_bottom_sheet.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/widgets/qr_code_start_bottom_sheet.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/widgets/switch_account_bottom_sheet.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/widgets/verif_status_bottom_sheet.dart';
import 'package:zpickup_mobile/presentation/connexion_screen/widgets/change_password_bottom_sheet.dart';
import 'package:zpickup_mobile/presentation/infos_screen/controller/infos_controller.dart';
import 'package:zpickup_mobile/presentation/notifications_screen/controller/notifications_controller.dart';
import 'package:zpickup_mobile/presentation/portefeuille_screen/controller/portefeuille_controller.dart';
import 'package:zpickup_mobile/services/NotifyConntroller.dart';
import 'package:zpickup_mobile/sockets/websocket_service.dart';
import 'package:logger/logger.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

import '../../../app/getxservice/UserSessionServiceInjected.dart';

class AccueilController extends GetxController {
  TextEditingController groupThirtySixController = TextEditingController();
  TextEditingController messageController = TextEditingController();

  AccueilController();

  StreamSubscription? _messageSub;

  NotificationsController notificationsController =
      Get.put(NotificationsController());

  AccueilModel accueilModelObj = AccueilModel();
  RxList products = RxList();
  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();
  RxList favoritesProductsIds = RxList();

  RxBool loading = false.obs;
  RxBool loading_for_race = false.obs;

  RxBool isGoing = false.obs;
  RxBool isLocationLoggingActive = true.obs;
  RxBool isAvailableDriversDrawerOpen = false.obs;

  RxString step_bottom_action = "go".obs;

  final RoundedLoadingButtonController btnController =
      RoundedLoadingButtonController();

  final RoundedLoadingButtonController btn2Controller =
      RoundedLoadingButtonController();

  Rx<TextEditingController> otpController = TextEditingController().obs;

  GoogleMapController? googleMapController;

  var zemInfos = {}.obs;

  bool isAccepted = false;

  final apiClient = ApiClient();

  String? raceId;
  String? qrcodeStart;
  String? qrcodeEnd;

  dynamic raceStatus = {}.obs;
  dynamic zem_accepted = null.obs;
  Rx<CameraPosition> kGooglePlex = CameraPosition(
    target: LatLng(6.371274272084531, 2.3920554778066268),
    zoom: 10,
  ).obs;

  RxList<LatLng> polylineCoordinates = <LatLng>[].obs;
  RxMap<PolylineId, Polyline> polylines = <PolylineId, Polyline>{}.obs;

  // dynamic polylines = {}.obs;
  RxDouble markerRotation = 0.0.obs;
  Rx<LatLng> currentPosition = LatLng(0, 0).obs;
  Timer? _movementSimulator;
  int _currentIndex = 0;
  final animationDuration = Duration(milliseconds: 1000);

  // begin google direction

  var bearing = 0.0.obs;
  Position? lastPosition;
  Rx<LatLng> currentLocation = LatLng(0.0, 0.0).obs;

  BitmapDescriptor navIcon = BitmapDescriptor.defaultMarker;

  BitmapDescriptor customerIcon = BitmapDescriptor.defaultMarker;
  var currentZemPosition = Rx<LatLng?>(null);
  Timer? periodicLocationLogger;

  final notifyController = Get.find<NotifyController>();

  final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: TextStyle(
          fontSize: 20, color: threeColor, fontWeight: FontWeight.w600),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(width: 1.0, color: ColorConstant.indigo3007f),
        ),
      ));

  final isZemBeforeStarted = false.obs;
  final isZemBeforeEnded = false.obs;

  var allDefaultNoticeList = [].obs;

  String? zemNoticeId;

  final RxString typeAction = ''.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    await loadZemStatus();
    await getAllDefaultNotice();
    initFirebaseMessagingServices();

    String token = await getSharedPrefReturn(prefToken);
    if (!token.isEmpty && token != "null") {
      Position position = await determinePosition();
      print("default position : " +
          position.latitude.toString() +
          " " +
          position.longitude.toString());
      currentLocation.value = LatLng(position.latitude, position.longitude);

      if (userSessionServiceInjected.user['race'] == null ||
          userSessionServiceInjected.user['race']['status'] == "pending") {
        googleMapController?.animateCamera(CameraUpdate.newCameraPosition(
          CameraPosition(
            target: currentLocation.value,
            zoom: 13,
            tilt: 60,
            bearing: bearing.value,
          ),
        ));
      }
    }
    await notificationsController.getUserNotifications();

  }

  void checkFirstTimeAccess() async {
    String? first_time = await getSharedPrefReturn(prefFirstTime);

    if (first_time == null || first_time == "true") {
      String? userCreatedAt = userSessionServiceInjected.user?["created_at"];

      if (userCreatedAt != null) {
        bool isInPromotionPeriod = await checkUserInPromotionPeriod(userCreatedAt);

        if (isInPromotionPeriod) {
          await showChangePasswordDialog();
        }
      }

      await saveSharedPref(prefFirstTime, "false");
    }
  }

  Future<bool> checkUserInPromotionPeriod(String userCreatedAt) async {
    final apiClient = ApiClient();
    var response = await apiClient.getFromApi(parrainageHistoryUrl);

    if (response["result"] != null) {
      List<dynamic> promotions = response["result"];
      DateTime userDate = DateTime.parse(userCreatedAt);

      for (var promotion in promotions) {
        DateTime startDate = DateTime.parse(promotion["start_date"]);
        DateTime endDate = DateTime.parse(promotion["end_date"]);

        if (userDate.isAfter(startDate) && userDate.isBefore(endDate)) {
          return true;
        }
      }
    }
    return false;
  }

  Future<void> showChangePasswordDialog() async {
    await Get.dialog(
      WillPopScope(
        onWillPop: () async => false,
        child: Column(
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
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        Text(
                          'lbl_connexion_security'.tr,
                          maxLines: null,
                          textAlign: TextAlign.center,
                          style: AppStyle.txtPoppinsRegular16.copyWith(
                            height: getVerticalSize(1.5),
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                child: Text(
                                  'no'.tr,
                                  style: TextStyle(fontSize: 17),
                                ),
                                style: ElevatedButton.styleFrom(
                                  minimumSize: const Size(0, 45),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: () async {
                                  Get.back();
                                  await findAuthUser();
                                },
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: ElevatedButton(
                                child: Text(
                                  "yes".tr,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Poppins"
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  minimumSize: const Size(0, 45),
                                  backgroundColor: ColorConstant.indigo300,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: () {
                                  Get.back();

                                  if (!Get.isRegistered<InfosController>()) {
                                    Get.put(InfosController());
                                  }

                                  Get.bottomSheet(
                                      ChangePasswordBottomSheet(),
                                      isScrollControlled: true,
                                      backgroundColor: Colors.transparent,
                                      enableDrag: false,
                                      isDismissible: false
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  }

  Future<void> fetchZemForRaceOnMap() async {
    print("===== fetchZemForRaceOnMap ====");
    Logger().i(userSessionServiceInjected.user);
    raceId = userSessionServiceInjected.user['race']["_id"];

    try {
      loading_for_race.value = true;
      var response =
          await apiClient.getFromApi(fetchZemForRaceUrl + '/$raceId');

      if (response != null && response.containsKey("result")) {
        List<dynamic> races = response["result"];
        print("Zems for race: $races");

        // Créer une nouvelle liste de marqueurs
        Set<Marker> newMarkers = {};

        for (var race in races) {
          zemInfos.value = race;
          isAccepted = race["user"]["race"] == raceId;
          BitmapDescriptor customIcon = await createCustomMarker(
            race["service_duration"].toString() + " min",
            isAccepted,
          );

          if (isAccepted) {
            zem_accepted = race;
            print("accepted_race : " + race.toString());
          }

          Marker marker = Marker(
            markerId: MarkerId(race['_id']),
            position:
                LatLng(race["service_latitude"], race["service_longitude"]),
            icon: customIcon,
            infoWindow: InfoWindow(
              title: "${race["user"]["firstname"]} ${race["user"]["lastname"]}",
            ),
          );
          newMarkers.add(marker);
        }

        print("==== newMarkers zem existing ==== : "+newMarkers.length.toString());

        // Remplacer complètement l'ancienne liste par la nouvelle
        accueilModelObj.markers.value.clear();
        accueilModelObj.markers.value.addAll(newMarkers);
        accueilModelObj.markers.refresh();

        if (newMarkers.isNotEmpty) {
          _centerMapOnClosestMarker();
        }
      } else {
        appSnackBar("error", "find_user_title".tr, "find_user_failed".tr);
      }

      loading_for_race.value = false;
    } catch (e) {
      loading_for_race.value = false;
      print("Erreur::::: $e");
    }
  }

  // Calcul de la distance et recentrage sur le marqueur le plus proche
  void _centerMapOnClosestMarker() async {
    if (googleMapController != null &&
        accueilModelObj.markers.value.isNotEmpty) {
      Marker? closestMarker;
      double closestDistance = double.infinity;
      Position? currentPosition = await determinePosition();

      for (var marker in accueilModelObj.markers.value) {
        double distance = Geolocator.distanceBetween(
          currentPosition.latitude,
          currentPosition.longitude,
          marker.position.latitude,
          marker.position.longitude,
        );

        if (distance < closestDistance) {
          closestDistance = distance;
          closestMarker = marker;
        }
      }

      if (closestMarker != null) {
        googleMapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(target: closestMarker.position, zoom: 10),
          ),
        );
      }
    }
  }

  Future<void> loadIsGoingState() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isGoing.value = prefs.getBool('isGoing') ?? false;
    // raceId = prefs.getString('raceId') ?? '';
  }

  // Sauvegarder l'état de isGoing dans SharedPreferences
  Future<void> saveIsGoingState() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('isGoing', isGoing.value);
    //prefs.setString('raceId', raceId ?? '');
  }

  void toggleGoStop() async {
    clearMap();
    try {
      loading.value = true;
      print("step_bottom_action : " + step_bottom_action.value.toString());

      if (step_bottom_action.value == "go") {
        Position position = await determinePosition();
        List<Placemark> placemarks = await placemarkFromCoordinates(
            position.latitude, position.longitude);
        var longitude = position.longitude;
        var latitude = position.latitude;

        Map<String, dynamic> map = {
          "initial_longitude": longitude,
          "initial_latitude": latitude,
        };
        if (placemarks.length > 0) {
          map = {
            ...map,
            "street": placemarks[0].street.toString(),
            "country": placemarks[0].country.toString(),
            "locality": placemarks[0].locality.toString(),
          };
        }

        // Envoyer le message via WebSocket
        final webSocketService = Get.find<WebSocketService>();
        webSocketService.sendMessageToServierViaSocket('race_request', {
          'type': 'start',
          'data': map,
          'timestamp': DateTime.now().toIso8601String(),
        });

        var responseGo = await apiClient.postFromApi(createRaceUrl, map);

        if (responseGo['result'] != null) {
          step_bottom_action.value = "stop";
          appSnackBar('success', 'lbl_race_title'.tr, 'msg_course_lancee'.tr);
          await findAuthUser();
          checkStepToShow();
          await fetchZemForRaceOnMap();
        } else {
          appSnackBar('error', 'lbl_race_title'.tr, responseGo['error']);
        }
      } else {
        _updateMapTimer?.cancel();
        _updateMapTimer = null;
        Map<String, dynamic> map2 = {
          "type_action": "stopped",
        };

        // Envoyer le message via WebSocket
        final webSocketService = Get.find<WebSocketService>();
        webSocketService.sendMessageToServierViaSocket('race_request', {
          'type': 'stop',
          'data': map2,
          'timestamp': DateTime.now().toIso8601String(),
        });

        var responseStop =
            await apiClient.patchFromApi(createRaceUrl + '/$raceId', map2);
        if (responseStop['result'] != null) {
          step_bottom_action.value = "go";
          await findAuthUser();
          checkStepToShow();
          appSnackBar('success', 'lbl_race_title'.tr, 'lbl_course_stop'.tr);

          accueilModelObj.markers.value.clear();
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.remove('raceId');
        }
      }

      loading.value = false;
    } catch (e) {
      loading.value = false;
      print(e.toString());
    }
  }

  void cancelRace() async {
    loading.value = true;

    // Appel à l'API pour annuler la course
    Map<String, dynamic> map = {
      "type_action": "canceled_by_customer",
    };

    var response =
        await apiClient.patchFromApi(createRaceUrl + '/$raceId', map);
    if (response['result'] != null) {
      step_bottom_action.value = "go"; // Réinitialiser l'état
      await findAuthUser(); // Mettre à jour les informations de l'utilisateur
      checkStepToShow();
      fetchDefaultDriverWhenReady();
      Get.back();
      appSnackBar('success', 'lbl_race_title'.tr, 'lbl_course_annulee'.tr);
      btnController.stop();
      accueilModelObj.markers.value.clear();
    } else {
      appSnackBar(
          'error', 'lbl_race_title'.tr, response['error']); // Message d'erreur
    }

    loading.value = false;

    resetRaceStatus();
  }

  void showQRCodeStartBottomSheet(valueQR, valuePinCode) {
    Get.bottomSheet(
      QRCodeStartBottomSheet(racePinCodeData: valuePinCode, qrData: valueQR),
      isScrollControlled: true,
      enableDrag: true,
      isDismissible: true,
    );
  }

  void showQRCodeEndBottomSheet() {
    Get.bottomSheet(
      QRCodeEndBottomSheet(qrData: raceStatus["qrcode_end"]),
    );
  }

  Timer? _updateMapTimer;

  @override
  void onReady() {
    super.onReady();
    // initFirebaseMessagingServices();
    checkStepToShow();
    fetchDefaultDriverWhenReady();
  }

  @override
  void onClose() {
    // Arrête le Timer pour éviter les fuites de mémoire
    _messageSub?.cancel();
    periodicLocationLogger?.cancel();
    _updateMapTimer?.cancel();
    _movementSimulator?.cancel();
    super.onClose();
  }

  checkStepToShow() {
    print("user init : " + userSessionServiceInjected.user.toString());
    raceId = null;
    if (userSessionServiceInjected.user != null) {
      if (userSessionServiceInjected.user['race'] == null) {
        step_bottom_action.value = "go";
        stopPeriodicLocationLogging();
        clearMap();
      }
      if (userSessionServiceInjected.user['race'] != null) {
        print("updateRaceDataStatus : " +
            userSessionServiceInjected.user['race']["status"].toString());

        // Gérer explicitement le statut 'stopped'
        if (userSessionServiceInjected.user['race']["status"] == "stopped") {
          step_bottom_action.value = "go";
          stopPeriodicLocationLogging();
          clearMap();
        } else {
          updateRaceData();
          step_bottom_action.value = "stop";

          if (userSessionServiceInjected.user['race']["status"] != "pending" &&
              userSessionServiceInjected.user['race']["status"] != "end") {
            step_bottom_action.value = "accepted";
            isLocationLoggingActive.value = true;
            startPeriodicLocationLogging();
          }
        }
      }
    }
  }

  void switchAccount(int index) async {
    final user = userSessionServiceInjected.user;

    switch (index) {
      case 0:
        if (user["user_type"] == "zem") {
          Get.bottomSheet(
              CustomSwitchAccountBottomSheet(
                  title: "lbl_switch_account".tr,
                  message: "log_switch_action_question".tr,
                  onConfirm: () async {
                    await updateUserType('customer');
                    Get.offNamedUntil(AppRoutes.splashScreen, (route) => false);
                  }),
              isScrollControlled: false);
        }

        break;

      case 1:
        if (user["user_type"] == "customer") {
          if (user['zem'] != null) {
            switch (user['zem']['profile_validation_status']) {
              case 'in_progress':
                Get.bottomSheet(
                    VerifStatusBottomSheet(
                        title: "lbl_account_zem_unvalidated".tr,
                        message: "lbl_account_zem_unvalidated_msg".tr,
                        onConfirm: () async {
                          Get.back();
                        }),
                    isScrollControlled: false);
                break;

              case 'rejected':
                Get.bottomSheet(
                    VerifStatusBottomSheet(
                        title: "lbl_account_zem_rejected".tr,
                        message: "lbl_account_zem_rejectd_msg".tr,
                        onConfirm: () async {
                          Get.back();
                        }),
                    isScrollControlled: false);
                break;

              case 'validated':
                Get.bottomSheet(
                    CustomSwitchAccountBottomSheet(
                        title: "lbl_switch_account".tr,
                        message: "log_switch_action_question".tr,
                        onConfirm: () async {
                          // Mettre à jour le type d'utilisateur avant le splash screen
                          await updateUserType('zem');
                          Get.offNamedUntil(
                              AppRoutes.splashScreen, (route) => false);
                        }),
                    isScrollControlled: false);
                break;

              default:
                Get.bottomSheet(
                    VerifStatusBottomSheet(
                        title: "lbl_account_zem_unvalidated".tr,
                        message: "lbl_account_zem_unvalidated_msg".tr,
                        onConfirm: () async {
                          Get.back();
                        }),
                    isScrollControlled: false);
                break;
            }
          } else {
            Get.bottomSheet(
                CustomSwitchAccountBottomSheet(
                    title: "lbl_no_account_zem".tr,
                    message: "lbl_begin_zem".tr,
                    onConfirm: () {
                      Get.toNamed(AppRoutes.becomeZemWelcomeScreen);
                    }),
                isScrollControlled: false);
          }
        }
        break;
    }
  }

  Future<void> updateUserType(String userType) async {
    final user_id = userSessionServiceInjected.user["_id"];

    String updateUserUrl = '$completeRegistrationUrl/' + user_id;

    try {
      Map<String, dynamic> payload = {"user_type": userType};

      var response = await apiClient.patchFromApi(updateUserUrl, payload);

      if (response['result'] != null) {
        await findAuthUser(); // Met à jour les informations de l'utilisateur
        appSnackBar("success", "lbl_succ_ss".tr, "lbl_switched_account".tr);
      } else {
        appSnackBar("error", "msg_title".tr, "lbl_failed_switch_account".tr);
      }
    } catch (e) {
      print("Erreur lors du changement de type d'utilisateur: $e");
      appSnackBar("error", "msg_title".tr, "lbl_error_occured".tr);
    }
  }

  fetchDefaultDriverWhenReady() {
    Logger logger = new Logger();
    logger.i(userSessionServiceInjected.user);
    if (userSessionServiceInjected.user != null) {
      if (userSessionServiceInjected.user['race'] != null) {
        fetchZemForRaceOnMap();
      }
    }
  }

  updateRaceData() {
    raceStatus = userSessionServiceInjected.user['race'];
    raceId = userSessionServiceInjected.user['race']["_id"];
  }

  updateGlobalUserSessionInformation(response) async {
    userSessionServiceInjected.user_exist.value = true;
    userSessionServiceInjected.user_token_exist.value = true;
    userSessionServiceInjected.user = response["result"];
  }

  findAuthUser() async {
    final apiClient = ApiClient();

    var response = await apiClient.getFromApi(getConnectedUserUrl);

    if (response['result'] != null) {
      if (response["result"].containsKey("errors")) {
        appSnackBar(
            "error", "find_user_failed".tr, response["result"]["errors"][0]);
      } else {
        updateGlobalUserSessionInformation(response);
      }
    } else {
      Get.offNamedUntil(AppRoutes.welcomeScreen, (route) => false);
    }
  }

  Future<void> initFirebaseMessagingServices() async {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Message reçu data accueil : ' + message.data.toString());
      allProcessRace(message.data);
      notificationsController.getUserNotifications();
    });
    print("All firebase messaging services started 2");
  }

  allProcessRace(notification_data) async {
    if (notification_data != null &&
        notification_data is Map &&
        notification_data.containsKey('type_action')) {
      typeAction.value = notification_data['type_action'];
    }
    await findAuthUser();
    dynamic user = userSessionServiceInjected.user;
    var logger = Logger();
    logger.i(notification_data);

    // Fermeture automatique du bottom sheet QR code si la course est acceptée
    if (user["race"] != null && user["race"]["status"] == "accepted") {
      if (Get.isBottomSheetOpen ?? false) {
        Get.back();
      }
    }
    if (user["user_type"] == "customer") {
      switch (notification_data["more_action"]) {
        case "fetch_zem":
          if (user["race"]["_id"] == notification_data["raceId"]) {
            fetchZemForRaceOnMap();
            checkStepToShow();
            startPeriodicLocationLogging();
          }

          break;

        case "zem_before_started":
          if (user["race"]["_id"] == notification_data["raceId"]) {
            print("------ zem_before_started ------");
            showInputDialog("zem_before_started");
            updateStartStatus(true);
            checkStepToShow();
          }
          break;

        case "zem_before_ended":
          if (user["race"]["_id"] == notification_data["raceId"]) {
            showInputDialog("zem_before_ended");
            updateEndStatus(true);
            checkStepToShow();
          }
          break;

        case "available_zem":
          fetchDefaultDriverWhenReady();
          break;

        case "available_zem_after_canceled_by_zem":
          fetchDefaultDriverWhenReady();
          checkStepToShow();
          break;

        case "race_auto_canceled":
          await findAuthUser();
          checkStepToShow();
          clearMap();
          break;
      }
    }
  }

  void handleRaceStatusUpdate(Map<String, dynamic> data) {
    print("Mise à jour du statut de la course reçue: ${data.toString()}");
    if (data.containsKey('type_action')) {
      typeAction.value = data['type_action'];
    }
    allProcessRace(data);
  }

  void showInputDialog(action) {
    final TextEditingController inputController = TextEditingController();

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
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      Text("lbl_race_add_pin".tr,
                          maxLines: null,
                          textAlign: TextAlign.center,
                          style: AppStyle.txtPoppinsRegular16.copyWith(
                            height: getVerticalSize(1.5),
                            fontSize: 18,
                          )),
                      const SizedBox(height: 10),
                      Padding(
                          padding: getPadding(top: 9),
                          child: Pinput(
                            defaultPinTheme: defaultPinTheme,
                            length: 4,
                            pinputAutovalidateMode:
                                PinputAutovalidateMode.onSubmit,
                            showCursor: true,
                            onCompleted: (pin) {
                              otpController.value.text = pin;
                            },
                            validator: (value) {
                              if (value!.isEmpty) {
                                btn2Controller.stop();
                                return "Obligatoire".tr;
                              } else if (value.length < 4) {
                                btn2Controller.stop();
                                return "Invalide";
                              }
                              return null;
                            },
                          )),
                      const SizedBox(height: 30),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              child: Text('lbl_race_cancel'.tr,
                                  style: TextStyle(fontSize: 17)),
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(0, 45),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () {
                                while (Get.isDialogOpen ?? false) {
                                  Get.back();
                                }
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: RoundedLoadingButton(
                              width: size.width * 0.35,
                              height: getSize(50),
                              child: Text("lbl_valider".tr,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Poppins")),
                              controller: btn2Controller,
                              onPressed: () {
                                Map<String, dynamic> payload = {};
                                switch (action) {
                                  case "zem_before_started":
                                    payload = {
                                      "type_action": "started",
                                      "code_pin": otpController.value.text
                                    };
                                    break;
                                  case "zem_before_ended":
                                    payload = {
                                      "type_action": "ended",
                                      "code_pin": otpController.value.text
                                    };
                                    break;
                                }
                                validationByCodePin(payload).then((_) {
                                  if (action == "zem_before_started") {
                                    updateStartStatus(true);
                                  } else {
                                    updateEndStatus(true);
                                  }
                                });
                              },
                              color: ColorConstant.indigo300,
                              borderRadius: 10,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  validationByCodePin(payload) async {
    var response =
        await apiClient.patchFromApi(createRaceUrl + '/$raceId', payload);
    if (response["result"] != null) {
      await findAuthUser();
      checkStepToShow();
      while (Get.isDialogOpen ?? false) {
        Get.back();
      }
      if (payload.type_action == "started") {
        updateStartStatus(true);
      } else if (payload.type_action == "ended") {
        updateEndStatus(true);
      }

      if (payload.type_action == "ended") {
        clearMap();
        showRatingDialog();
      }
    } else {
      appSnackBar("error", "lbl_race_title".tr, response['error']);
    }

    btn2Controller.stop();
  }

  // Fonction pour initialiser le trajet
  Future<void> initializeRoute(LatLng start, LatLng destination) async {
    try {
      // Simulons quelques points pour le trajet (dans un cas réel, vous utiliseriez l'API Google Directions)
      polylineCoordinates.value = [
        start,
        LatLng(
          start.latitude + (destination.latitude - start.latitude) * 0.25,
          start.longitude + (destination.longitude - start.longitude) * 0.25,
        ),
        LatLng(
          start.latitude + (destination.latitude - start.latitude) * 0.5,
          start.longitude + (destination.longitude - start.longitude) * 0.5,
        ),
        LatLng(
          start.latitude + (destination.latitude - start.latitude) * 0.75,
          start.longitude + (destination.longitude - start.longitude) * 0.75,
        ),
        destination,
      ];

      // Créer la polyline
      final PolylineId polylineId = PolylineId('route');
      final Polyline polyline = Polyline(
        polylineId: polylineId,
        color: Colors.blue,
        points: polylineCoordinates,
        width: 3,
      );

      polylines[polylineId] = polyline;
      currentPosition.value = start;
      _currentIndex = 0;

      googleMapController?.animateCamera(
        CameraUpdate.newLatLng(start),
      );
    } catch (e) {
      print('Erreur lors de l\'initialisation du trajet: $e');
    }
  }

  // Fonction pour démarrer la simulation du mouvement
  void startMovementSimulation() {
    if (_movementSimulator?.isActive ?? false) return;

    _movementSimulator = Timer.periodic(animationDuration, (timer) {
      if (_currentIndex >= polylineCoordinates.length - 1) {
        timer.cancel();
        return;
      }

      final start = polylineCoordinates[_currentIndex];
      final end = polylineCoordinates[_currentIndex + 1];

      // Calculer la rotation pour le marqueur
      markerRotation.value = calculateBearing(start, end);

      // Animer le mouvement
      animateMarker(start, end);

      _currentIndex++;
    });
  }

  // Fonction pour animer le marqueur
  void animateMarker(LatLng start, LatLng end) {
    var latTween = Tween<double>(
      begin: start.latitude,
      end: end.latitude,
    );

    var lngTween = Tween<double>(
      begin: start.longitude,
      end: end.longitude,
    );

    // Utiliser Timer.periodic pour une animation fluide
    var step = 0;
    const fps = 30;
    final stepCount = (animationDuration.inMilliseconds / 1000 * fps).round();

    Timer.periodic(Duration(milliseconds: (1000 / fps).round()), (Timer timer) {
      step++;

      if (step <= stepCount) {
        final double progress = step / stepCount;

        currentPosition.value = LatLng(
          latTween.transform(progress),
          lngTween.transform(progress),
        );

        // Centrer la caméra sur la position actuelle
        googleMapController?.animateCamera(
          CameraUpdate.newLatLng(currentPosition.value),
        );
      } else {
        timer.cancel();
      }
    });
  }

  // Calculer l'orientation du marqueur
  double calculateBearing(LatLng start, LatLng end) {
    double lat1 = start.latitude * pi / 180;
    double lng1 = start.longitude * pi / 180;
    double lat2 = end.latitude * pi / 180;
    double lng2 = end.longitude * pi / 180;

    double dLon = lng2 - lng1;
    double y = sin(dLon) * cos(lat2);
    double x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(dLon);
    double bearing = atan2(y, x);

    return bearing * 180 / pi;
  }

  sendMessage() async {
    // print("ZEM PHONE NUMBER : " + raceStatus["zem"]["user"]["phone_number"]);

    Map<String, dynamic> map = {
      phone_number: zemInfos['user']
          ['phone_number'], // Ajout des guillemets pour la clé
      message: messageController.value.text
    };

    var response = await apiClient.postFromApi(sendMessageUrl, map);
    btnController.stop();

    if (response["result"] != null) {
      if (response["result"].containsKey("errors")) {
        appSnackBar("error", "Erreur", response["result"]["errors"][0]);
      } else {
        Get.back();
        appSnackBar(
            "success", "lbl_message_send".tr, "lbl_zem_receive_message".tr);
        messageController.value.text == ""; // Correction de l'opérateur == en =
      }
    }
  }

  Future<void> sendLocation() async {
    print("sendLocation");

    Position position = await determinePosition();
    List<Placemark> placemarks =
        await placemarkFromCoordinates(position.latitude, position.longitude);
    if (userSessionServiceInjected.user["race"] == null) {
      stopPeriodicLocationLogging();
      print("sendLocation : cancel");
      return;
    }
    Map<String, dynamic> map = {
      "user": userSessionServiceInjected.user["_id"],
      "race": userSessionServiceInjected.user["race"]["_id"],
      "status": userSessionServiceInjected.user["race"]["status"],
      "latitude": position.latitude,
      "longitude": position.longitude,
    };

    if (placemarks.length > 0) {
      map = {
        ...map,
        "street": placemarks[0].street.toString(),
        "country": placemarks[0].country.toString(),
        "locality": placemarks[0].locality.toString(),
      };
    }

    try {
      var response = await apiClient.postFromApi(raceHistoryUrl, map);
      if (response['result'] != null) {
        if (userSessionServiceInjected.user["race"] == null) {
          stopPeriodicLocationLogging();
        }
      }
    } catch (e) {
      print("course : " + e.toString());
    }
  }

  //begin google direction

  Future<void> getDirections(LatLng origin, LatLng destination) async {
    final String apiKey = googleApiKey;
    final String url =
        "https://maps.googleapis.com/maps/api/directions/json?origin=${origin.latitude},${origin.longitude}&destination=${destination.latitude},${destination.longitude}&key=$apiKey";
    print("getDirections :" + url);

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      if ((data['routes'] as List).isNotEmpty) {
        final List<LatLng> polylineCoordinates = [];
        final points = data['routes'][0]['overview_polyline']['points'];
        polylineCoordinates.addAll(_decodePolyline(points));

        // Add polyline to the map
        polylines[PolylineId('route')] = Polyline(
          polylineId: PolylineId('route'),
          points: polylineCoordinates,
          color: Colors.blue,
          width: 5,
        );
        update();
      } else {
        print('No route found');
      }
    } else {
      print('Error fetching directions: ${response.body}');
    }
  }

  List<LatLng> _decodePolyline(String encoded) {
    List<LatLng> polyline = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lng += dlng;

      polyline.add(LatLng(lat / 1E5, lng / 1E5));
    }
    return polyline;
  }

  Future<void> setCustomMarkerIcon() async {
    customerIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(size: Platform.isIOS? Size(28, 28) : Size(48, 48)),
      // Taille personnalisée pour l'icône
      'assets/images/zem_icon.png',
    );

    navIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(size: Platform.isIOS? Size(28, 28) : Size(48, 48)),
      'assets/icon/icon_nav.png',
    );
  }

  void updateDataWhenAcceptedRace(dynamic newData) async {
    print("newData : " + newData.toString());
    print("availableRaceInfos.value : " + currentZemPosition.value.toString());
    List<Marker> markers = [];
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    await setCustomMarkerIcon();
    LatLng destination = currentZemPosition.value ??
        LatLng(position.latitude, position.longitude);
    LatLng origin = LatLng(position.latitude, position.longitude);

    Marker marker = Marker(
        markerId: MarkerId('nav'),
        position: origin,
        rotation: position.heading,
        // Tourne l'icône
        anchor: Offset(0.5, 0.5),
        zIndex: 100,
        icon: navIcon);
    markers.add(marker);

    if (userSessionServiceInjected.user["race"] != null) {
      dynamic the_race = userSessionServiceInjected.user["race"];
      if (userSessionServiceInjected.user["race"]["status"] != "pending" &&
          userSessionServiceInjected.user["race"]["status"] != "end") {
        Marker marker = Marker(
            markerId: MarkerId('customer'),
            position: destination,
            icon: customerIcon,
            onTap: () async {
              LatLng origin = LatLng(position.latitude, position.longitude);
              await getDirections(origin, destination);
              startMapUpdateTimer(origin, destination);
            });
        markers.add(marker);

        switch (userSessionServiceInjected.user["race"]["status"]) {
          case "start":
            destination =
                LatLng(the_race['latitude_start'], the_race['longitude_start']);
            origin = LatLng(position.latitude, position.longitude);
            Marker marker = Marker(
              markerId: MarkerId('depart_point'),
              position: destination,
              icon: BitmapDescriptor.defaultMarker,
            );
            markers.add(marker);
            break;
        }

        accueilModelObj.markers.value.clear();
        accueilModelObj.markers.value.addAll(markers.toSet());
        accueilModelObj.markers.refresh();

        await getDirections(origin, destination);
        startMapUpdateTimer(origin, destination);
      }
    }
  }

  void startCompassTracking() {
    FlutterCompass.events!.listen((CompassEvent event) {
      if (event.heading != null) {
        bearing.value = event.heading!; // Met à jour l'orientation
      }
    });
  }

  void startMapUpdateTimer(origin, destination) {
    Geolocator.getPositionStream(
      locationSettings:
          LocationSettings(accuracy: LocationAccuracy.high, distanceFilter: 5),
    ).listen((Position position) {
      if (position.latitude == currentLocation.value.latitude &&
          position.longitude == currentLocation.value.longitude) {
        return;
      }
      updateBearing(position); // Met à jour la direction
      currentLocation.value = LatLng(position.latitude, position.longitude);

      googleMapController?.animateCamera(CameraUpdate.newCameraPosition(
        CameraPosition(
          target: currentLocation.value,
          zoom: 18,
          tilt: 60,
          bearing: bearing.value, // Oriente la carte
        ),
      ));
    });
  }

  void startMapUpdateTimerSimple(origin, destination) {
    googleMapController?.animateCamera(CameraUpdate.newLatLngBounds(
      LatLngBounds(
        southwest: LatLng(
          min(origin.latitude, destination.latitude),
          min(origin.longitude, destination.longitude),
        ),
        northeast: LatLng(
          max(origin.latitude, destination.latitude),
          max(origin.longitude, destination.longitude),
        ),
      ),
      100.0,
    ));
  }

  void updateBearing(Position position) {
    if (lastPosition != null) {
      double newBearing = Geolocator.bearingBetween(
        lastPosition!.latitude,
        lastPosition!.longitude,
        position.latitude,
        position.longitude,
      );
      bearing.value = newBearing; // Met à jour la rotation de la carte
    }
    lastPosition = position;
  }

  goLive(destination) async {
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    LatLng origin = LatLng(position.latitude, position.longitude);
    await getDirections(origin, destination);
  }

  void syncLiveLocation(race) async {
    print("syncLiveLocation");
    if (race != null) {
      var response =
          await apiClient.getFromApi(raceLiveLocationUrl + '/' + race["_id"]);
      if (response['result'] != null) {
        if (response['result']['race_zem_live_history'] != null) {
          currentZemPosition.value = new LatLng(
              response['result']['race_zem_live_history']['latitude'],
              response['result']['race_zem_live_history']['longitude']);
        } else {
          currentZemPosition.value = new LatLng(
              response['result']['race']["zem"]['service_latitude'],
              response['result']['race']["zem"]['service_longitude']);
        }

        print("live-locations");
        print(currentZemPosition.value.toString());
        updateDataWhenAcceptedRace({"race": "accepted"});
      }
    }
  }

  void startPeriodicLocationLogging() {
    void logLocation() async {
      if (!isLocationLoggingActive.value) return;
      if (userSessionServiceInjected.user["race"] != null) {
        print("startPeriodicLocationLogging");
        syncLiveLocation(userSessionServiceInjected.user["race"]);
        sendLocation();
        Future.delayed(Duration(seconds: 5), logLocation);
      }
    }

    logLocation();
  }

  void stopPeriodicLocationLogging() {
    isLocationLoggingActive.value = false;
  }

  onMarkerTapped(LatLng destination) async {
    print("raceStatus infos : " + raceStatus.toString());
    if (raceStatus != null) {
      Get.bottomSheet(
        CustomZemDetailsBottomSheet(raceStatus: raceStatus),
        isScrollControlled: true,
        enableDrag: false,
      );
    } else {
      print("raceStatus est null, bottomSheet non affiché");
    }
  }

  void clearMap() {
    accueilModelObj.markers.value.clear();
    polylines.value.clear();
    update();
  }

  void toggleAvailableDriversDrawer() {
    isAvailableDriversDrawerOpen.value = !isAvailableDriversDrawerOpen.value;
  }

  double calculateDistance(LatLng driverPosition) {
    if (currentLocation.value == null) return 0.0;

    return Geolocator.distanceBetween(
          currentLocation.value.latitude,
          currentLocation.value.longitude,
          driverPosition.latitude,
          driverPosition.longitude,
        ) /
        1000; // Conversion en kilomètres
  }

  void zoomToDriver(Marker marker) {
    googleMapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: marker.position,
          zoom: 15,
        ),
      ),
    );
  }

  Map<String, dynamic> getDriverInfo(Marker marker) {
    // Rechercher les informations du transporteur dans zemInfos
    if (zemInfos.value is List) {
      for (var zems in zemInfos.value as List) {
        if (zems['_id'] == marker.markerId.value) {
          // Calculer la distance en utilisant les coordonnées de service
          double distance = Geolocator.distanceBetween(
                currentLocation.value.latitude,
                currentLocation.value.longitude,
                zems['service_latitude'],
                zems['service_longitude'],
              ) /
              1000; // Conversion en kilomètres

          String? photoUrl = zems['user']['zem']['zem_profile_image'] != null
              ? originUrl + zems['user']['zem']['zem_profile_image']
              : null;

          return {
            'name': "${zems['user']['firstname']} ${zems['user']['lastname']}",
            'photo': photoUrl,
            'distance': distance,
            'duration': zems['service_duration'] ?? 0,
          };
        }
      }
    }
    return {
      'name': marker.infoWindow.title ?? '',
      'photo': null,
      'distance': 0.0,
      'duration': 0,
    };
  }

  void updateStartStatus(bool value) {
    isZemBeforeStarted.value = value;
    saveZemStatus(); // Sauvegarder l'état après modification
    if (value) {
      isZemBeforeEnded.value = false;
    }
  }

  void updateEndStatus(bool value) {
    isZemBeforeEnded.value = value;
    saveZemStatus(); // Sauvegarder l'état après modification
    if (value) {
      isZemBeforeStarted.value = false;
    }
  }

  void handlePinAction(String action) {
    if (action == "zem_before_started") {
      updateStartStatus(true);
    } else {
      updateEndStatus(true);
    }
  }

  // Sauvegarder l'état dans SharedPreferences
  Future<void> saveZemStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isZemBeforeStarted', isZemBeforeStarted.value);
    await prefs.setBool('isZemBeforeEnded', isZemBeforeEnded.value);
  }

  // Charger l'état depuis SharedPreferences
  Future<void> loadZemStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isZemBeforeStarted.value = prefs.getBool('isZemBeforeStarted') ?? false;
    isZemBeforeEnded.value = prefs.getBool('isZemBeforeEnded') ?? false;
  }

  void resetRaceStatus() {
    isZemBeforeStarted.value = false;
    isZemBeforeEnded.value = false;
    saveZemStatus(); // Sauvegarder l'état après réinitialisation
    update();
  }

  void handleZemAvailable(Map<String, dynamic> data) {
    allProcessRace(data);
  }

  showRatingDialog() {
    print('🎯 Affichage du dialog de notation');

    int tempRating = 0;
    int? selectedNoticeIndex;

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
                            "lbl_noter_course".tr,
                            maxLines: null,
                            textAlign: TextAlign.center,
                            style: AppStyle.txtPoppinsRegular16.copyWith(
                              height: getVerticalSize(1.5),
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Etoiles
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(5, (index) {
                                return IconButton(
                                  icon: Icon(
                                    index < tempRating
                                        ? Icons.star_outlined
                                        : Icons.star_border_outlined,
                                    color: Colors.amber,
                                    size: 25,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      tempRating = index + 1;
                                    });
                                  },
                                );
                              }),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Notices avec radio
                          Obx(
                            () => Column(
                              children: allDefaultNoticeList.map((notice) {
                                int index =
                                    allDefaultNoticeList.indexOf(notice);
                                return RadioListTile<int>(
                                  value: index,
                                  groupValue: selectedNoticeIndex,
                                  onChanged: (int? value) {
                                    setState(() {
                                      selectedNoticeIndex = value;
                                    });
                                  },
                                  title: Text(
                                    notice['value'] ?? '',
                                    style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: 'Poppins'),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          const SizedBox(height: 30),

                          // Boutons alignés sur la même ligne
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
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: ElevatedButton(
                                  child: Text(
                                    "lbl_send".tr,
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: "Poppins"),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    minimumSize: const Size(0, 45),
                                    backgroundColor: ColorConstant.indigo300,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  onPressed: (tempRating == 0 || selectedNoticeIndex == null)
                                      ? null
                                      : () async {  // Ajout de async
                                    final raceId = this.raceId ?? raceStatus["_id"];
                                    final customerId = userSessionServiceInjected.user["_id"];
                                    final zemId = raceStatus['zem'];
                                    final notice = allDefaultNoticeList[selectedNoticeIndex!];

                                    Get.back();

                                    // Poster la note
                                    await postNewNotice(
                                        raceId,
                                        customerId,
                                        zemId,
                                        tempRating,
                                        notice['_id'],
                                        notice['value']
                                    );

                                    await Future.delayed(Duration(milliseconds: 300));

                                    await Get.dialog(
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
                                                  child: Column(
                                                    children: [
                                                      const SizedBox(height: 10),
                                                      Text(
                                                        "Voulez-vous ajouter un commentaire ?",
                                                        maxLines: null,
                                                        textAlign: TextAlign.center,
                                                        style: AppStyle.txtPoppinsRegular16.copyWith(
                                                          height: getVerticalSize(1.5),
                                                          fontSize: 18,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 30),
                                                      Row(
                                                        children: [
                                                          Expanded(
                                                            child: ElevatedButton(
                                                              child: Text('no'.tr, style: TextStyle(fontSize: 17)),
                                                              style: ElevatedButton.styleFrom(
                                                                minimumSize: const Size(0, 45),
                                                                shape: RoundedRectangleBorder(
                                                                  borderRadius: BorderRadius.circular(8),
                                                                ),
                                                              ),
                                                              onPressed: () => Get.back(),
                                                            ),
                                                          ),
                                                          const SizedBox(width: 10),
                                                          Expanded(
                                                            child: ElevatedButton(
                                                              child: Text(
                                                                "yes".tr,
                                                                style: TextStyle(
                                                                    color: Colors.white,
                                                                    fontSize: 17,
                                                                    fontWeight: FontWeight.bold,
                                                                    fontFamily: "Poppins"
                                                                ),
                                                              ),
                                                              style: ElevatedButton.styleFrom(
                                                                minimumSize: const Size(0, 45),
                                                                backgroundColor: ColorConstant.indigo300,
                                                                shape: RoundedRectangleBorder(
                                                                  borderRadius: BorderRadius.circular(8),
                                                                ),
                                                              ),
                                                              onPressed: () {
                                                                Get.back();
                                                                openCommentBottomSheet();
                                                              },
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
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
                                ),
                              ),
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
  }

  Future<void> getAllDefaultNotice() async {
    try {
      loading.value = true;
      var response = await apiClient.getFromApi("$allDefaultNotice");
      if (response != null && response['result'] != null) {
        if (response['result'] is List) {
          allDefaultNoticeList.value = response['result'];

          print(
              "All Default Notice :::::::::::: ${allDefaultNoticeList.value}");
        }
        loading.value = false;
      } else {
        appSnackBar(
            "type", "Erreur", "Erreur lors de la récupération des FAQs");
      }
    } catch (e) {
      appSnackBar("error", "Erreur", e.toString());
      debugPrint("error message :::::::: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }

  postNewNotice(raceId, customerId, zemId, note_value, default_notice_id,
      default_notice_value) async {
    String postNewNoticeZemUrl = '$noticeZemUrl';

    Map<String, dynamic> map = {
      "raceId": raceId,
      "customerId": customerId,
      "zemId": zemId,
      "note_value": note_value,
      "default_notice_id": default_notice_id,
      "default_notice_value": default_notice_value,
    };

    var response = await apiClient.postFromApi(postNewNoticeZemUrl, map);

    if (response["result"] != null) {
      if (response["result"].containsKey("errors")) {
        appSnackBar("error", "post notice doesn't work as expect",
            response["result"]["errors"][0]);
      } else {
        appSnackBar("success", "Parfait", "Note envoyée !");

        zemNoticeId = response['result']['_id'];

        print("NOTICE ID : ${zemNoticeId}");
      }
    } else {
      appSnackBar(
          "error", "post notice doesn't work as expect", response["error"]);
    }
  }

  void openCommentBottomSheet() {
    TextEditingController commentController = TextEditingController();

    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Ajouter un commentaire",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            TextField(
              controller: commentController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Votre commentaire...",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            CustomButton(
              text: "lbl_send".tr,
              width: double.infinity,
              variant: ButtonVariant.OutlineIndigo300,
              fontStyle: ButtonFontStyle.PoppinsBold16Indigo300,
              alignment: Alignment.center,
              onTap: () async {
                String comment = commentController.text.trim();
                if (comment.isEmpty) {
                  appSnackBar("error", "Erreur",
                      "Le commentaire ne peut pas être vide !");
                  return;
                }

                var response = await apiClient.patchFromApi(
                  '$noticeZemUrl$zemNoticeId',
                  {"comment": comment},
                );
                if (response["result"] != null) {
                  Get.back(); // Ferme le bottom sheet
                  appSnackBar("success", "Succès", "Commentaire ajouté !");
                } else {
                  appSnackBar(
                      "error", "Erreur", "Impossible d'ajouter le commentaire");
                }
              },
            )
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  Future<void> refreshRaceView() async {
    try {
      // Afficher un indicateur de chargement
      loading_for_race.value = true;

      // Mettre à jour les informations de l'utilisateur
      await findAuthUser();

      // Mettre à jour les données de course
      updateRaceData();

      // Vérifier l'étape à afficher
      checkStepToShow();

      // Rafraîchir la carte Google Maps
      if (googleMapController != null) {
        Position position = await determinePosition();
        googleMapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: LatLng(position.latitude, position.longitude),
              zoom: 15,
              tilt: 60,
              bearing: bearing.value,
            ),
          ),
        );
      }

      // Rafraîchir l'interface utilisateur
      update();

      // Afficher un message de succès
      appSnackBar('success', 'lbl_race_title'.tr, 'lbl_page_refreshed'.tr);
    } catch (e) {
      // Gérer les erreurs
      print("Erreur lors du rafraîchissement de la vue: $e");
      appSnackBar('error', 'lbl_race_title'.tr, 'lbl_refresh_failed'.tr);
    } finally {
      // Masquer l'indicateur de chargement
      loading_for_race.value = false;
    }
  }
}

Future<BitmapDescriptor> createCustomMarker(
    String text, bool isAccepted) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  const size = Size(120, 120);

  final userSessionService = Get.find<UserSessionServiceInjected>();

  final painter = CircleMarkerPainter(
    text: text,
    isAccepted: isAccepted,
    userSessionService: userSessionService,
  );

  await painter.paintAsync(canvas, size);

  final picture = recorder.endRecording();
  final img = await picture.toImage(size.width.toInt(), size.height.toInt());
  final byteData = await img.toByteData(format: ui.ImageByteFormat.png);
  final bytes = byteData!.buffer.asUint8List();

  return BitmapDescriptor.fromBytes(bytes);
}
