import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/share_screen/controller/share_controller.dart';

class ShareBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ShareController());
  }
}