import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:super_tooltip/super_tooltip.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/connexion_screen/models/connexion_model.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/presentation/connexion_screen/widgets/change_password_bottom_sheet.dart';
import 'package:zpickup_mobile/presentation/infos_screen/controller/infos_controller.dart';
import 'package:zpickup_mobile/sockets/websocket_service.dart';

import '../../../app/getxservice/UserSessionServiceInjected.dart';
import '../../../data/apiClient/api_client.dart';
import '../../../data/functions/Functions.dart';
import '../../../data/models/country.dart';

class ConnexionController extends GetxController {
  TextEditingController passwordController = TextEditingController();

  Rx<ConnexionModel> connexionModelObj = ConnexionModel().obs;

  final countries = <Country>[].obs;
  final dropDownValueCountry = Country(id: "1", name: "name", image: "").obs;
  RxBool loadingCountry = true.obs;

  TextEditingController phoneNumberController = TextEditingController();

  final RoundedLoadingButtonController btnController =
      RoundedLoadingButtonController();

  final superTooltipcontroller = SuperTooltipController();

  final userSessionServiceInjected = Get.find<UserSessionServiceInjected>();

  RxString type_account = "".obs;
  RxBool is_checked = false.obs;
  RxBool isPasswordVisible = false.obs;

  @override
  void onInit() {
    super.onInit();
    is_checked.value = false;
  }

  @override
  void onReady() {
    super.onReady();
    fetchCountry();
  }

  @override
  void onClose() {
    super.onClose();
    passwordController.dispose();
  }

  onSelected(dynamic value) {
    dropDownValueCountry.value = value;
  }

  void toggleCheckbox(bool? value) {
    is_checked.value = value ?? false;
  }

  fetchCountry() {
    loadingCountry.value = true;
    dynamic jsonCountries = [
      {
        "id": "1",
        "image": ImageConstant.imgImage1,
        "name": "+229",
        "selected": true
      },
      /* {
        "id": "2",
        "image": ImageConstant.imgFlagFr,
        "name": "+33",
        "selected": false
      },
      {
        "id": "3",
        "image": ImageConstant.imgFlagUsa,
        "name": "+1",
        "selected": false
      }, */
    ];
    countries.value =
        (jsonCountries as List).map((i) => Country.fromJson(i)).toList();
    if (countries.value.length > 0) {
      dropDownValueCountry.value = countries.value[0];
      onSelected(dropDownValueCountry.value);
    }
    loadingCountry.value = false;
  }

  void doSomething() async {
    btnController.stop();
  }

  findAuthUser() async {
    final apiClient = ApiClient();
    var response = await apiClient.getFromApi(getConnectedUserUrl);

    if (response["result"] != null) {
      if (response["result"].containsKey("errors")) {
        appSnackBar(
            "error", "find_user_failed", response["result"]["errors"][0]);
      } else {
        updateGlobalUserSessionInformation(response);
        if (response["result"]["user_type"] == "customer") {
          Get.offNamedUntil(AppRoutes.accueilScreen, (route) => false);
        } else {
          Get.offNamedUntil(AppRoutes.accueilZemScreen, (route) => false);
        }
      }
    } else {
      Get.offNamedUntil(AppRoutes.welcomeScreen, (route) => false);
    }
  }

  updateGlobalUserSessionInformation(response) async {
    userSessionServiceInjected.user_exist.value = true;
    userSessionServiceInjected.user_token_exist.value = true;
    userSessionServiceInjected.user = response["result"];
    print("user connected : " + response["result"].toString());
    userSessionServiceInjected.profileValidationStatus.value =
        response["result"]["profile_validation_status"] ?? "unknown";

    // Initialiser le WebSocket de manière asynchrone avec gestion d'erreur
    try {
      final webSocketService = Get.find<WebSocketService>();
      await webSocketService.init();
      print("✅ WebSocket initialisé avec succès");
    } catch (e) {
      print("❌ Erreur lors de l'initialisation du WebSocket: $e");
      // Tentative de réinitialisation
      try {
        final webSocketService = Get.find<WebSocketService>();
        await webSocketService.init();
        print("✅ WebSocket réinitialisé avec succès");
      } catch (e) {
        print("❌ Échec de la réinitialisation du WebSocket: $e");
      }
    }
  }

  Future<bool> checkUserInPromotionPeriod(String userCreatedAt) async {
    final apiClient = ApiClient();
    var response = await apiClient.getFromApi(parrainageHistoryUrl);

    if (response["result"] != null) {
      List<dynamic> promotions = response["result"];

      // Convertir userCreatedAt en DateTime
      DateTime userDate = DateTime.parse(userCreatedAt);

      // Vérifier si l'utilisateur est dans une période de promotion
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

  void signIn() async {
    try {
      final apiClient = ApiClient();

      // 1) Récupérer le FCM token de l'appareil
      final String? fcmToken = await FirebaseMessaging.instance.getToken();

      Map<String, dynamic> map = {
        "strategy": "local",
        "phone_number": dropDownValueCountry.value.name + phoneNumberController.value.text,
        "password": passwordController.value.text,
        // 2) Envoyer le fcm_token au backend
        "fcm_token": fcmToken,
      };

      var response = await apiClient.postFromApi(userLoginUrl, map);

      if (!Get.isRegistered<ConnexionController>()) return;
      doSomething();

      if (response["result"] != null) {
        if (response["result"].containsKey("errors")) {
          appSnackBar("error", "authentication_failed".tr, response["result"]["errors"][0]);
          return;
        }

        await saveSharedPref(prefToken, response["result"][accessToken]);
        userSessionServiceInjected.user_token.value = response["result"][accessToken];

        // 3) Chargement du user + init WebSocket
        await findAuthUser();

      } else {
        appSnackBar("error", "authentication_failed".tr, response["error"]);
      }
    } catch (e) {
      print("Erreur de connexion: $e");
      appSnackBar("error", "error".tr, "Une erreur est survenue");
    }
  }

  /*void signIn() async {
    try {
      final apiClient = ApiClient();
      Map<String, dynamic> map = {
        "strategy": "local",
        phone_number: dropDownValueCountry.value.name + phoneNumberController.value.text,
        password: passwordController.value.text
      };

      var response = await apiClient.postFromApi(userLoginUrl, map);

      if (!Get.isRegistered<ConnexionController>()) return;
      doSomething();

      if (response["result"] != null) {
        if (response["result"].containsKey("errors")) {
          appSnackBar("error", "authentication_failed".tr,
              response["result"]["errors"][0]);
          return;
        }

        await saveSharedPref(prefToken, response["result"][accessToken]);
        userSessionServiceInjected.user_token.value = response["result"][accessToken];

        // Gérer le premier accès
        String? first_time = await getSharedPrefReturn(prefFirstTime);
        if (first_time == null || first_time == "true") {
          String? userCreatedAt = response["result"]["user"]?["created_at"];
          if (userCreatedAt != null) {
            bool isInPromotionPeriod = await checkUserInPromotionPeriod(userCreatedAt);
            if (isInPromotionPeriod) {
              await _showChangePasswordDialog();
            } else {
              await Get.offAllNamed(AppRoutes.splashScreen);
            }
          } else {
            await Get.offAllNamed(AppRoutes.splashScreen);
          }
        } else {
          await findAuthUser();
        }

        await saveSharedPref(prefFirstTime, "false");
      } else {
        appSnackBar("error", "authentication_failed".tr, response["error"]);
      }
    } catch (e) {
      print("Erreur de connexion: $e");
      appSnackBar("error", "error".tr, "Une erreur est survenue");
    }
  }*/

  Future<void> _showChangePasswordDialog() async {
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
}
