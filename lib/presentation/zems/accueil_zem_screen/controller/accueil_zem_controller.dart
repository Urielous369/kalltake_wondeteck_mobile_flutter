import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:super_tooltip/super_tooltip.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/controller/accueil_controller.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/widgets/switch_account_bottom_sheet.dart';
import 'package:zpickup_mobile/presentation/notifications_screen/controller/notifications_controller.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/model/accueil_zem_model.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/widgets/custom_race_detail_bottom_sheet.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/widgets/qr_code_scanner_bottom_sheet.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/widgets/race_pin_code_bottom_sheet.dart';
import 'package:zpickup_mobile/services/NotifyConntroller.dart';
import 'package:logger/logger.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

class AccueilZemController extends GetxController {
  AccueilZemController();

  AccueilZemModel accueilZemModelObj = AccueilZemModel();
  final superTooltipcontroller = SuperTooltipController();

  TextEditingController messageController = TextEditingController();
  TextEditingController pinController = TextEditingController();

  NotificationsController notificationsController =
      Get.put(NotificationsController());

  final notifyController = Get.find<NotifyController>();

  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();

  final RoundedLoadingButtonController btnController =
      RoundedLoadingButtonController();

  final RoundedLoadingButtonController btnPinController = RoundedLoadingButtonController();
  final RoundedLoadingButtonController btnQrController = RoundedLoadingButtonController();

  StreamSubscription? _messageSub;

  final apiClient = ApiClient();

  RxBool loading = false.obs;
  RxBool isSearching = false.obs;
  RxBool isSlideToActVisible = false.obs;

  ProfilController controller = Get.put(ProfilController());

  var zemStatus = {}.obs;
  GoogleMapController? googleMapController;

  var availableRaceInfos = {}.obs;

  var zemId;
  var zemServiceLatitude;
  var zemServiceLongitude;

  var zemRaceId;

  var searchRadius = "5".obs;

  dynamic raceStatus = {}.obs;
  String? raceId;

  Rx<CameraPosition> kGooglePlex = CameraPosition(
    target: LatLng(6.371274272084531, 2.3920554778066268),
    zoom: 10,
  ).obs;

  RxBool loading_for_race = false.obs;
  RxString step_bottom_action = "zem_account_warning".obs;
  RxInt remainingDays = 0.obs;

  var temporalCheckValues = {}.obs;

  //begin google
  RxMap<PolylineId, Polyline> polylines = <PolylineId, Polyline>{}.obs;
  BitmapDescriptor customerIcon = BitmapDescriptor.defaultMarker;
  BitmapDescriptor navIcon = BitmapDescriptor.defaultMarker;
  bool isLocationLoggingActive = true;

  var bearing = 0.0.obs;
  Position? lastPosition;
  Rx<LatLng> currentLocation = LatLng(0.0, 0.0).obs;
  var currentUserPosition = Rx<LatLng?>(null);

  //end google

  RxBool isAvailableCustomersDrawerOpen = false.obs;

  @override
  void onInit() async {
    // TODO: implement onInit
    super.onInit();
    String token = await getSharedPrefReturn(prefToken);
    if (!token.isEmpty && token != "null") {
      Position position = await determinePosition();
      currentLocation.value = LatLng(position.latitude, position.longitude);
      print("currentlocation : " + currentLocation.value.toString());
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
    setCustomMarkerIcon();
    await notificationsController.getUserNotifications();
    getSearchRadius();
    getRemainingDays();
    initFirebaseMessagingServices();
  }

  @override
  void onReady() {
    super.onReady();
    //initFirebaseMessagingServices();
    checkStepToShow();
    fetchDefaultDriverWhenReady();
  }

  void onCustomerMarketTap(race) {
    availableRaceInfos.value = race;
    Get.bottomSheet(
      CustomRaceDetailBottomSheet(
        onDataSend: updateDataWhenAcceptedRace,
      ),
      isScrollControlled: true,
      enableDrag: false,
    );
  }

  Future<void> getSearchRadius() async {
    var response = await apiClient.getFromApi(configsUrl + "by-key/ray");
    if (response["result"] != null) {
      searchRadius.value = response["result"]["value"];
    }
  }

  Future<void> updateSearchRadius(newRadius) async {
    zemId = userSessionServiceInjected.user["zem"]["_id"];

    Map<String, dynamic> map = {
      "ray": newRadius,
    };

    try {
      var response = await apiClient.patchFromApi(
        originUrl + 'zems/update-rayon/$zemId',
        map,
      );

      if (response["result"] != null) {
        searchRadius.value = newRadius;
        await getAvailableRaces();
        appSnackBar(
            'success', 'lbl_race_title'.tr, 'Rayon de recherche mis à jour');
      } else {
        appSnackBar('error', 'lbl_race_title'.tr, response["error"]);
      }
    } catch (e) {
      appSnackBar('error', 'lbl_race_title'.tr, 'msg_network_error'.tr);
      print(e.toString());
    }
  }

  Future<void> getAvailableRaces() async {
    try {
      loading_for_race.value = true;
      var response = await apiClient.getFromApi(getAvailableRacesUrl);

      if (response != null && response.containsKey("result")) {
        List<dynamic> available_races = response["result"];
        List<Marker> newMarkers = [];

        for (var available_race in available_races) {
          zemRaceId = available_race['_id'];
          BitmapDescriptor customIcon = await createCustomMarker(
              available_race["service_duration"].toString() + " min", false);

          Marker maker = Marker(
              markerId: MarkerId(available_race['_id']),
              position: LatLng(available_race['initial_latitude'],
                  available_race['initial_longitude']),
              icon: customIcon,
              infoWindow: InfoWindow(
                  title: available_race['user']["firstname"] +
                      ' ' +
                      available_race['user']["lastname"]),
              onTap: () => onCustomerMarketTap(available_race));
          newMarkers.add(maker);
        }
        accueilZemModelObj.usersMakersOnMapZem.value.clear();
        accueilZemModelObj.usersMakersOnMapZem.value.addAll(newMarkers);

        if (newMarkers.isNotEmpty) {
          _centerMapOnClosestMarker();
        }
        loading_for_race.value = false;
      } else {
        loading_for_race.value = false;
        appSnackBar("error", "lbl_race_title".tr, "msg_network_error".tr);
      }
    } catch (e) {
      loading_for_race.value = false;
      appSnackBar("error", "lbl_race_title".tr, "msg_network_error".tr);
      print(e.toString());
    }
  }

  Future<void> beginCustomerSearch() async {
    try {
      zemId = userSessionServiceInjected.user["zem"]["_id"];
      loading.value = true;

      Position position = await determinePosition();
      zemServiceLatitude = position.latitude;
      zemServiceLongitude = position.longitude;
      Map<String, dynamic> map = {
        "service": true,
        "service_latitude": zemServiceLatitude,
        "service_longitude": zemServiceLongitude,
        "type_action": "change_status"
      };
      var response =
          await apiClient.patchFromApi(becomeZemUrl + '/$zemId', map);

      if (response['result'] != null) {
        appSnackBar(
            'success', 'lbl_race_title'.tr, 'lbl_race_search_customer'.tr);
        loading.value = false;
        await findAuthUser();
        checkStepToShow();
        startPeriodicLocationLogging();
        await getAvailableRaces();
      } else {
        loading.value = false;
        appSnackBar('error', 'lbl_race_title'.tr, response["error"]);
      }
    } catch (e) {
      loading.value = false;
      //appSnackBar('error', 'lbl_race_title'.tr, 'msg_network_error'.tr);
      print(e.toString());
    }
  }

  void _centerMapOnClosestMarker() async {
    if (googleMapController != null &&
        accueilZemModelObj.usersMakersOnMapZem.value.isNotEmpty) {
      Marker? closestMarker;
      double closestDistance = double.infinity;
      Position? currentPosition = await determinePosition();

      for (var marker in accueilZemModelObj.usersMakersOnMapZem.value) {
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

  Future<void> stopCustomerSearch() async {
    loading.value = true;
    zemId = userSessionServiceInjected.user["zem"]["_id"];

    Map<String, dynamic> map = {
      "service": false,
      "service_latitude": null,
      "service_longitude": null,
      "type_action": "change_status"
    };

    try {
      var response =
          await apiClient.patchFromApi(becomeZemUrl + '/$zemId', map);
      if (response['result'] != null) {
        appSnackBar('success', 'lbl_race_title'.tr,
            'lbl_race_search_close_customer'.tr);
        loading.value = false;
        accueilZemModelObj.usersMakersOnMapZem.value.clear();
        await findAuthUser();
        checkStepToShow();
      } else {
        loading.value = false;
        appSnackBar('error', 'lbl_race_title'.tr, response["error"]);
      }
    } catch (e) {
      loading.value = false;
      appSnackBar('error', 'lbl_race_title'.tr, 'msg_network_error'.tr);
      print(e.toString());
    }
  }

  Future<bool> acceptRace(race) async {
    Position position = await determinePosition();
    List<Placemark> placemarks =
        await placemarkFromCoordinates(position.latitude, position.longitude);

    Map<String, dynamic> map = {
      "type_action": "accepted",
      "latitude_accepted": position.latitude,
      "longitude_accepted": position.longitude,
    };

    if (placemarks.length > 0) {
      map = {
        ...map,
        "street_accepted": placemarks[0].street.toString(),
        "country_accepted": placemarks[0].country.toString(),
        "locality_accepted": placemarks[0].locality.toString(),
      };
    }

    try {
      var response =
          await apiClient.patchFromApi(createRaceUrl + '/' + race["_id"], map);
      if (response['result'] != null) {
        Get.back();
        await findAuthUser();
        checkStepToShow();
        updateSelectedRace();
        appSnackBar(
            'success', 'lbl_race_title'.tr, 'lbl_accepted_race_info'.tr);
        accueilZemModelObj.usersMakersOnMapZem.value.clear();
        btnController.stop();
        Timer.periodic(Duration(seconds: 5), (Timer timer) {
          sendLocation();
        });
        return true;
      } else {
        appSnackBar("error", "lbl_race_title".tr, response['error']);
        btnController.stop();
        return false;
      }
    } catch (e) {
      print("course : " + e.toString());
      appSnackBar("error", "lbl_race_title".tr, "msg_network_error".tr);
    }

    btnController.stop();
    return false;
  }

  Future<Map<String, dynamic>?> getRaceByQRCode(String qrCode) async {
    try {
      var response =
          await apiClient.getFromApi('$createRaceUrl/by-qrcode/$qrCode');
      if (response['result'] != null && response['result'].isNotEmpty) {
        return response['result'];
      }
    } catch (e) {
      print("Erreur lors de la récupération de la course : $e");
    }
    return null;
  }

  Future<Map<String, dynamic>?> getRaceByPinCode(String racePinCode) async {
    try {
      var response = await apiClient.getFromApi('$createRaceUrl/by-pin-code/$racePinCode');
      if (response['result'] != null && response['result'].isNotEmpty) {
        return response['result'];
      }
    } catch (e) {
      print("Erreur lors de la récupération de la course : $e");
    }
    return null;
  }

  Future<bool> acceptRaceByQRCode(String qrCode) async {
    final race = await getRaceByQRCode(qrCode);
    if (race == null) {
      appSnackBar("error", "lbl_race_title".tr,
          "Aucune course trouvée pour ce QR code.");
      btnController.stop();
      return false;
    }

    final raceId = race['_id'];

    Position position = await determinePosition();
    List<Placemark> placemarks =
        await placemarkFromCoordinates(position.latitude, position.longitude);

    Map<String, dynamic> map = {
      "type_action": "zem_qr_code_scan",
      "qrcode_start": qrCode,
      "latitude_accepted": position.latitude,
      "longitude_accepted": position.longitude,
    };

    if (placemarks.isNotEmpty) {
      map.addAll({
        "street_accepted": placemarks[0].street ?? "",
        "country_accepted": placemarks[0].country ?? "",
        "locality_accepted": placemarks[0].locality ?? "",
      });
    }

    try {
      var response =
          await apiClient.patchFromApi('$createRaceUrl/$raceId', map);
      if (response['result'] != null) {
        Get.back();
        await findAuthUser();
        checkStepToShow();
        updateSelectedRace();
        appSnackBar(
            'success', 'lbl_race_title'.tr, 'lbl_accepted_race_info'.tr);
        accueilZemModelObj.usersMakersOnMapZem.value.clear();
        btnController.stop();
        Timer.periodic(Duration(seconds: 5), (Timer timer) {
          sendLocation();
        });
        return true;
      } else {
        appSnackBar("error", "lbl_race_title".tr, response['error']);
        btnController.stop();
        return false;
      }
    } catch (e) {
      print("course : " + e.toString());
      appSnackBar("error", "lbl_race_title".tr, "msg_network_error".tr);
    }

    btnController.stop();
    return false;
  }

  Future<bool> acceptRaceByPinCode(String racePinCode) async {
    final race = await getRaceByPinCode(racePinCode);

    if (race == null) {
      appSnackBar("error", "lbl_race_title".tr,
          "Aucune course trouvée pour ce code pin.");
      btnController.stop();
      return false;
    }

    final raceId = race['_id'];

    Position position = await determinePosition();
    List<Placemark> placemarks =
    await placemarkFromCoordinates(position.latitude, position.longitude);

    Map<String, dynamic> map = {
      "type_action": "zem_accept_by_race_pin_code",
      "race_pin_code": racePinCode,
      "latitude_accepted": position.latitude,
      "longitude_accepted": position.longitude,
    };

    if (placemarks.isNotEmpty) {
      map.addAll({
        "street_accepted": placemarks[0].street ?? "",
        "country_accepted": placemarks[0].country ?? "",
        "locality_accepted": placemarks[0].locality ?? "",
      });
    }

    try {
      var response =
      await apiClient.patchFromApi('$createRaceUrl/$raceId', map);
      if (response['result'] != null) {
        Get.back();
        await findAuthUser();
        checkStepToShow();
        updateSelectedRace();
        appSnackBar(
            'success', 'lbl_race_title'.tr, 'lbl_accepted_race_info'.tr);
        accueilZemModelObj.usersMakersOnMapZem.value.clear();
        btnController.stop();
        Timer.periodic(Duration(seconds: 5), (Timer timer) {
          sendLocation();
        });
        return true;
      } else {
        appSnackBar("error", "lbl_race_title".tr, response['error']);
        btnController.stop();
        return false;
      }
    } catch (e) {
      print("course : " + e.toString());
      appSnackBar("error", "lbl_race_title".tr, "msg_network_error".tr);
    }

    btnController.stop();
    return false;
  }

  void cancelRace() async {
    loading.value = true;

    Map<String, dynamic> map = {
      "type_action": "canceled_by_zem",
    };

    var responseStop =
        await apiClient.patchFromApi(createRaceUrl + '/$raceId', map);
    if (responseStop['result'] != null) {
      step_bottom_action.value = "go";
      await findAuthUser();
      checkStepToShow();
      fetchDefaultDriverWhenReady();
      appSnackBar('success', 'lbl_race_title'.tr, 'lbl_course_annulee'.tr);
      btnController.stop();
      Get.back();
    } else {
      appSnackBar('error', 'lbl_race_title'.tr,
          responseStop['error']); // Message d'erreur
    }

    loading.value = false;
  }

  Future<void> requireCodePinToStart(race) async {
    Position position = await determinePosition();
    Map<String, dynamic> map = {
      "type_action": "zem_before_started",
      "longitude_start": position.longitude,
      "latitude_start": position.latitude
    };
    List<Placemark> placemarks =
        await placemarkFromCoordinates(position.latitude, position.longitude);

    if (placemarks.length > 0) {
      map = {
        ...map,
        "street_start": placemarks[0].street.toString(),
        "country_start": placemarks[0].country.toString(),
        "locality_start": placemarks[0].locality.toString(),
      };
    }

    try {
      var response =
          await apiClient.patchFromApi(createRaceUrl + '/' + race["_id"], map);
      if (response['result'] != null) {
        await findAuthUser();
        checkStepToShow();
        updateSelectedRace();
        Get.back();

        appSnackBar(
            'success', 'lbl_race_title'.tr, 'lbl_zem_waiting_code_pin'.tr);
      } else {
        Get.back();
        appSnackBar("error", "lbl_race_title".tr, response['error']);
      }
    } catch (e) {
      Get.back();
      print("course : " + e.toString());
      appSnackBar("error", "lbl_race_title".tr, "msg_network_error".tr);
    }
    btnController.stop();
  }

  Future<void> requireCodePinToEnd(race) async {
    Position position = await determinePosition();
    Map<String, dynamic> map = {
      "type_action": "zem_before_ended",
      "longitude_end": position.longitude,
      "latitude_end": position.latitude
    };

    List<Placemark> placemarks =
        await placemarkFromCoordinates(position.latitude, position.longitude);

    if (placemarks.length > 0) {
      map = {
        ...map,
        "street_end": placemarks[0].street.toString(),
        "country_end": placemarks[0].country.toString(),
        "locality_end": placemarks[0].locality.toString(),
      };
    }

    try {
      var response =
          await apiClient.patchFromApi(createRaceUrl + '/' + race["_id"], map);
      if (response['result'] != null) {
        await findAuthUser();
        checkStepToShow();
        updateSelectedRace();
        Get.back();

        appSnackBar(
            'success', 'lbl_race_title'.tr, 'lbl_zem_waiting_code_pin'.tr);
      } else {
        Get.back();
        appSnackBar("error", "lbl_race_title".tr, response['error']);
      }
    } catch (e) {
      Get.back();

      print("course : " + e.toString());
      appSnackBar("error", "lbl_race_title".tr, "msg_network_error".tr);
    }
    btnController.stop();
  }

  void searchOrStopButton() {
    if (step_bottom_action.value == "go") {
      beginCustomerSearch();
    } else {
      stopCustomerSearch();
    }
  }

  void checkStepToShow() {
    raceId = null;
    if (userSessionServiceInjected.user != null) {
      if (userSessionServiceInjected.user['zem'] != null) {
        final profileValidationStatus =
            userSessionServiceInjected.user['zem']['profile_validation_status'];

        if (profileValidationStatus == "validated") {
          print("profile_validation_status race: " +
              step_bottom_action.value.toString());

          if (userSessionServiceInjected.user['race'] == null) {
            step_bottom_action.value = "go";
            if (userSessionServiceInjected.user['zem']["service"]) {
              step_bottom_action.value = "stop";
            }
            stopPeriodicLocationLogging();
            clearMap();
          } else {
            updateRaceData();

            switch (userSessionServiceInjected.user['race']["status"]) {
              case "accepted":
                step_bottom_action.value = "accepted";
                isLocationLoggingActive = true;
                startPeriodicLocationLogging();
                break;

              case "start":
                step_bottom_action.value = "started";
                isLocationLoggingActive = true;
                startPeriodicLocationLogging();
                break;
            }
          }
        } else if (profileValidationStatus == "rejected") {
          step_bottom_action.value = "zem_account_rejected";
        } else {
          step_bottom_action.value = "zem_account_warning";
        }
      }
    }
  }

  fetchDefaultDriverWhenReady() {
    if (userSessionServiceInjected.user != null) {
      if (userSessionServiceInjected.user['zem'] != null) {
        if (userSessionServiceInjected.user['zem']
                ["profile_validation_status"] ==
            "validated") {
          if (userSessionServiceInjected.user['race'] == null) {
            if (userSessionServiceInjected.user['zem']["service"]) {
              getAvailableRaces();
            }
          }
        }
      }
    }
  }

  updateSelectedRace() {
    if (userSessionServiceInjected.user != null) {
      if (userSessionServiceInjected.user['zem'] != null) {
        if (userSessionServiceInjected.user['zem']
                ["profile_validation_status"] ==
            "validated") {
          if (userSessionServiceInjected.user['race'] != null) {
            if (userSessionServiceInjected.user['zem']["service"]) {
              print("race : " +
                  userSessionServiceInjected.user["race"].toString());
              availableRaceInfos.value =
                  userSessionServiceInjected.user['race'];
            }
          }
        }
      }
    }
  }

  updateRaceData() {
    raceStatus = userSessionServiceInjected.user['race'];
    availableRaceInfos.value = userSessionServiceInjected.user['race'];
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

  getARace(id) async {
    final apiClient = ApiClient();

    var response = await apiClient.getFromApi(createRaceUrl + "/" + id);

    if (response['result'] != null) {
      availableRaceInfos.value = response['result'];
      print("race result");
      print(response['result']);
    }
  }

  Future<void> initFirebaseMessagingServices() async {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Message reçu data accueil zem : ' + message.data.toString());
      allProcessRace(message.data);
      notificationsController.getUserNotifications();
    });
    print("All firebase messaging services started 2");
  }

  allProcessRace(notification_data) async {
    await findAuthUser();
    dynamic user = userSessionServiceInjected.user;
    var logger = Logger();
    logger.i(notification_data);
    if (user["user_type"] == "zem") {
      switch (notification_data["more_action"]) {
        case "started":
          if (user["race"]["_id"] == notification_data["raceId"]) {
            updateSelectedRace();
            updateRaceData();
            await getARace(notification_data["raceId"]);
            checkStepToShow();
          }
          break;

        case "ended":
          await getARace(notification_data["raceId"]);
          checkStepToShow();
          break;

        case "available_race":
          fetchDefaultDriverWhenReady();
          break;

        case "available_race_after_canceled_by_customer":
          fetchDefaultDriverWhenReady();
          checkStepToShow();
          break;

        case "service_auto_stopped":
          isSearching.value = false;
          loading.value = false;
          await findAuthUser();
          checkStepToShow();
          clearMap();
          break;
      }
    }
  }

  void switchAccount() async {
    final user = userSessionServiceInjected.user;

    if (user['user_type'] == 'zem') {
      Get.bottomSheet(
          CustomSwitchAccountBottomSheet(
              title: "lbl_switch_account".tr,
              message: "log_switch_action_question".tr,
              onConfirm: () async {
                // Mettre à jour le type d'utilisateur avant le splash screen
                await updateUserType('customer');
                Get.offNamedUntil(AppRoutes.splashScreen, (route) => false);
              }),
          isScrollControlled: false);
    } else if (user['zem'] == null) {
      // Si l'utilisateur n'a pas de compte zem
      Get.bottomSheet(
          CustomSwitchAccountBottomSheet(
              title: "Création du compte zem",
              message: "Voulez-vous vraiment devenir un zem ?",
              onConfirm: () {
                Get.toNamed(AppRoutes.becomeZemWelcomeScreen);
              }),
          isScrollControlled: false);
    } else {
      // L'utilisateur a un compte zem mais est actuellement en mode customer
      Get.bottomSheet(
          CustomSwitchAccountBottomSheet(
              title: "lbl_switch_account".tr,
              message: "Voulez-vous passer sur votre compte zem ?",
              onConfirm: () async {
                // Mettre à jour le type d'utilisateur avant le splash screen
                await updateUserType('zem');
                Get.offNamedUntil(AppRoutes.splashScreen, (route) => false);
              }),
          isScrollControlled: false);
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
        appSnackBar("success", "Succès", "Vous venez de changer de compte");
      } else {
        appSnackBar("error", "Erreur", "Impossible de changer de compte");
      }
    } catch (e) {
      print("Erreur lors du changement de type d'utilisateur: $e");
      appSnackBar("error", "Erreur", "Une erreur est survenue");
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

  Future<void> checkZemValidationStatus() async {
    final apiClient = ApiClient();
    zemId = userSessionServiceInjected.user["zem"]["_id"];

    var response =
        await apiClient.getFromApi(checkTemporaryStatusUrl + '/$zemId');

    if (response['result'] != null) {
      temporalCheckValues.value = response['result'];
      print("CHECK TEMPORAL");
      print(response['result']);
    }
  }

  Future<void> getRemainingDays() async {
    try {
      var response = await apiClient.getFromApi(
          '$checkTemporaryStatusUrl${userSessionServiceInjected.user["zem"]["_id"]}');
      if (response != null && response['result'] != null) {
        if (response['result']['is_temporal'] == true &&
            response['result']['remaining_days'] != null) {
          remainingDays.value = response['result']['remaining_days'];
          await superTooltipcontroller.showTooltip();
        }
      }
    } catch (e) {
      print("Erreur lors de la récupération des jours restants: $e");
    }
  }

  void updateLoadingState(bool value) {
    loading.value = value;
  }

  void handleRaceStatusChange(String status) {
    if (status == 'start') {
      updateLoadingState(false);
    }
  }

  //begin google direction

  Future<void> getDirections(LatLng origin, LatLng destination) async {
    final String apiKey = googleApiKey;
    final String url =
        "https://maps.googleapis.com/maps/api/directions/json?origin=${origin.latitude},${origin.longitude}&destination=${destination.latitude},${destination.longitude}&key=$apiKey";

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
          width: 12,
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
      'assets/images/customer_icon.png',
    );

    navIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(size: Platform.isIOS? Size(28, 28) : Size(48, 48)),
      'assets/icon/icon_nav.png',
    );
  }

  void startPeriodicLocationLogging() {
    void logLocation() async {
      if (!isLocationLoggingActive) return;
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
    isLocationLoggingActive = false;
  }

  void updateDataWhenAcceptedRace(dynamic newData) async {
    print("newData : " + newData.toString());
    print("availableRaceInfos.value : " + availableRaceInfos.value.toString());
    List<Marker> markers = [];
    await setCustomMarkerIcon();
    LatLng destination = currentUserPosition.value ??
        LatLng(availableRaceInfos.value["initial_latitude"],
            availableRaceInfos.value["initial_longitude"]);

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    LatLng origin = LatLng(position.latitude, position.longitude);

    Marker marker = Marker(
        markerId: MarkerId('nav'),
        position: origin,
        rotation: position.heading,
        // Tourne l'icône
        anchor: Offset(0.5, 0.5),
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
              Position position = await Geolocator.getCurrentPosition(
                  desiredAccuracy: LocationAccuracy.high);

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

        accueilZemModelObj.usersMakersOnMapZem.value.clear();
        accueilZemModelObj.usersMakersOnMapZem.value.addAll(markers.toSet());
        accueilZemModelObj.usersMakersOnMapZem.refresh();

        await getDirections(origin, destination);
        startMapUpdateTimer(origin, destination);
      }
    }
  }

  void syncLiveLocation(race) async {
    print("syncLiveLocation");
    if (race != null) {
      var response =
          await apiClient.getFromApi(raceLiveLocationUrl + '/' + race["_id"]);
      if (response['result'] != null) {
        if (response['result']['race_user_live_history'] != null) {
          currentUserPosition.value = new LatLng(
              response['result']['race_user_live_history']['latitude'],
              response['result']['race_user_live_history']['longitude']);
        } else {
          currentUserPosition.value =
              new LatLng(race['initial_latitude'], race['initial_longitude']);
        }

        print("live-locations");
        print(currentUserPosition.value.toString());
        updateDataWhenAcceptedRace({"race": "accepted"});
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
          bearing: bearing.value,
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

  void clearMap() {
    accueilZemModelObj.usersMakersOnMapZem.value.clear();
    polylines.value.clear();
    update();
  }

//end google direction

  zemSendMessage() async {
    // print("ZEM PHONE NUMBER : " + raceStatus["zem"]["user"]["phone_number"]);

    Map<String, dynamic> map = {
      phone_number: raceStatus['user']['phone_number'],
      // Ajout des guillemets pour la clé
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

  void toggleAvailableCustomersDrawer() {
    isAvailableCustomersDrawerOpen.value =
        !isAvailableCustomersDrawerOpen.value;
  }

  double calculateDistance(LatLng customerPosition) {
    if (currentLocation.value == null) return 0.0;

    return Geolocator.distanceBetween(
          currentLocation.value.latitude,
          currentLocation.value.longitude,
          customerPosition.latitude,
          customerPosition.longitude,
        ) /
        1000; // Conversion en kilomètres
  }

  void zoomToCustomer(Marker marker) {
    googleMapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: marker.position,
          zoom: 15,
        ),
      ),
    );
  }

  Map<String, dynamic> getCustomerInfo(Marker marker) {
    // Rechercher les informations du client dans availableRaceInfos
    if (availableRaceInfos.value != null) {
      var race = availableRaceInfos.value;
      if (race['_id'] == marker.markerId.value) {
        // Calculer la distance en utilisant les coordonnées initiales
        double distance = Geolocator.distanceBetween(
              currentLocation.value.latitude,
              currentLocation.value.longitude,
              race['initial_latitude'],
              race['initial_longitude'],
            ) /
            1000; // Conversion en kilomètres

        String? photoUrl = race['user']['user_profile_image'] != null
            ? originUrl + race['user']['user_profile_image']
            : null;

        return {
          'name': "${race['user']['firstname']} ${race['user']['lastname']}",
          'photo': photoUrl,
          'distance': distance,
          'duration': race['service_duration'] ?? 0,
        };
      }
    }
    return {
      'name': marker.infoWindow.title ?? '',
      'photo': null,
      'distance': 0.0,
      'duration': 0,
    };
  }

  @override
  void onClose() {
    _messageSub?.cancel();
  }

  void showQRCodeScannerBottomSheet() {
    Get.bottomSheet(
      QRCodeScannerBottomSheet(
        onQRCodeScanned: (String code) async {
          await acceptRaceByQRCode(code);
        },
      ),
      isScrollControlled: true,
      enableDrag: true,
      isDismissible: true,
    );
  }

  void showRacePinCodeBottomSheet() {
    Get.bottomSheet(
      RacePinCodeBottomSheet(
        onRacePinCodeEntered: (String racePinCode) async {
          await acceptRaceByPinCode(racePinCode);
        },
      ),
      isScrollControlled: true,
      enableDrag: true,
      isDismissible: true,
    );
  }

  void handleNewRace(Map<String, dynamic> data) {
    allProcessRace(data);
  }

  void openQROrPinCodeDialog() {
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
                    mainAxisSize: MainAxisSize.min, // Ajout de cette ligne
                    children: [
                      const SizedBox(height: 10),
                      Text("Accepter la course par :",
                          maxLines: null,
                          textAlign: TextAlign.center,
                          style: AppStyle.txtPoppinsRegular16.copyWith(
                            height: getVerticalSize(1.5),
                            fontSize: 18,
                          )),
                      const SizedBox(height: 10),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CustomButton(
                            height: getSize(50),
                            width: size.width * 0.50,
                            text: "Code Pin",
                            margin: getMargin(
                              top: 26,
                              bottom: 5,
                            ),
                            variant: ButtonVariant.OutlineBlueGrey800,
                            fontStyle: ButtonFontStyle.PoppinsBold16White,
                            alignment: Alignment.center,
                            onTap: () {
                              Get.back();
                              showRacePinCodeBottomSheet();
                            },
                          ),
                          CustomButton(
                            width: size.width * 0.50,
                            height: getSize(50),
                            text: "Scanner QR Code",
                            margin: getMargin(
                              top: 26,
                              bottom: 5,
                            ),
                            variant: ButtonVariant.OutlineIndigo300,
                            fontStyle: ButtonFontStyle.PoppinsBold16Indigo300,
                            alignment: Alignment.center,
                            onTap: () {
                              Get.back();
                              showQRCodeScannerBottomSheet();
                            },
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
}
