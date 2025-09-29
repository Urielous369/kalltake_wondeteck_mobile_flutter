import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/controller/accueil_zem_controller.dart';

class AccueilZemBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AccueilZemController());
  }
}