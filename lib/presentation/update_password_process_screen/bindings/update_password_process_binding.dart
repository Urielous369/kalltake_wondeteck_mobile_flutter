import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/update_password_process_screen/controller/update_password_process_controller.dart';


class UpdatePasswordProcessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => UpdatePasswordProcessController());
  }
}
