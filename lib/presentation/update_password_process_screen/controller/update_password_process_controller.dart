import 'package:get/get.dart';
import 'package:zpickup_mobile/core/app_export.dart';

class UpdatePasswordProcessController extends GetxController {
  goToLoginScreen() {
    Get.offNamedUntil(AppRoutes.connexionScreen, (route) => false);
  }
}