
import 'package:get/get.dart';
import 'package:zpickup_mobile/sockets/websocket_service.dart';

import '../../../core/constants/constants.dart';
import '../../../data/functions/Functions.dart';
import '../../../routes/app_routes.dart';

class SignOutBottomSheetController extends GetxController{

  final webSocketService = Get.find<WebSocketService>();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }

  signOut() async {
    await removeSharedPref(prefToken);
    webSocketService.dispose();
    Get.offNamedUntil(AppRoutes.welcomeScreen, (route) => false);
  }
}