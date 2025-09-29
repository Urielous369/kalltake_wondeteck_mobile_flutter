import 'dart:ui';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/controller/accueil_controller.dart';
import 'package:zpickup_mobile/presentation/splash_screen/models/splash_model.dart';
import 'package:zpickup_mobile/sockets/websocket_service.dart';

import '../../../app/getxservice/UserSessionServiceInjected.dart';
import '../../../data/apiClient/api_client.dart';

class SplashController extends GetxController {
  Rx<SplashModel> splashModelObj = SplashModel().obs;
  final userSessionServiceInjected = Get.find<UserSessionServiceInjected>();
  final accueilController = Get.find<AccueilController>();

  @override
  Future<void> onReady() async {
    super.onReady();
    Get.updateLocale(const Locale('fr', 'FR'));

     /*SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove(prefToken);*/
    Future.delayed(const Duration(milliseconds: 3000), () async {
      String token = await getSharedPrefReturn(prefToken);
      print("token: " + token);

      if (token.isEmpty || token == "null") {
        Get.offNamedUntil(AppRoutes.welcomeScreen, (route) => false);
      } else {
        await findAuthUser();

      }
    });
  }

  findAuthUser() async {
    final apiClient = ApiClient();

    var response = await apiClient.getFromApi(getConnectedUserUrl);
    print("splash-page");
    if (response['result'] != null) {
      updateGlobalUserSessionInformation(response);
      if (response['result']['user_type'] == 'customer') {
        Get.offNamedUntil(AppRoutes.accueilScreen, (route) => false);
      } else if (response['result']['user_type'] == 'zem') {
        Get.offNamedUntil(AppRoutes.accueilZemScreen, (route) => false);
      }
    } else {
      Get.offNamedUntil(AppRoutes.welcomeScreen, (route) => false);
    }
  }

  updateGlobalUserSessionInformation(response) async{
    userSessionServiceInjected.user_exist.value = true;
    userSessionServiceInjected.user_token_exist.value = true;
    userSessionServiceInjected.user = response["result"];
    print("user connected : "+response["result"].toString());
    userSessionServiceInjected.profileValidationStatus.value =
        response["result"]["profile_validation_status"] ?? "unknown";

        final webSocketService = Get.find<WebSocketService>();
  await webSocketService.init();

    //Update fcm token for notification
    updateFcmToken(response["result"]["_id"], await getSharedPrefReturn(fcmToken));
  }

  @override
  void onClose() {
    super.onClose();
  }
}
