import 'package:zpickup_mobile/presentation/accueil_screen/controller/accueil_controller.dart';

import '../controller/splash_controller.dart';
import 'package:get/get.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashController());
    Get.lazyPut(()=>AccueilController());
  }
}
