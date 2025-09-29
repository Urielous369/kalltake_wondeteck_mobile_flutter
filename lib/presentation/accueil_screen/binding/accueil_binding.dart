import 'package:zpickup_mobile/presentation/accueil_one_container_screen/controller/accueil_one_container_controller.dart';

import '../controller/accueil_controller.dart';
import 'package:get/get.dart';

class AccueilBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AccueilController());
  }
}
