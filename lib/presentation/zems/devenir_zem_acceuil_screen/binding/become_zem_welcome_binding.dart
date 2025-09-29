import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/zems/devenir_zem_acceuil_screen/controller/devenir_zem_accueil_controller.dart';

class BecomeZemWelcomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BecomeZemWelcomeController());
  }
}