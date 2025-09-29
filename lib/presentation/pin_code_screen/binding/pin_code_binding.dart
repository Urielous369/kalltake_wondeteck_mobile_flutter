import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/inscription_client_infos_screen/controller/inscription_client_infos_controller.dart';
import 'package:zpickup_mobile/presentation/pin_code_screen/controller/pin_code_controller.dart';

class PinCodeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PinCodeController());
  }
}