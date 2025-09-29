import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/zems/devenir_zem_screen/controller/devenir_zem_controller.dart';

class BecomeZemBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BecomeZemController());
  }
}