import 'package:zpickup_mobile/presentation/inscription_client_infos_screen/controller/inscription_client_infos_controller.dart';

import '../controller/validation_code_controller.dart';
import 'package:get/get.dart';

class ValidationCodeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ValidationCodeController());
    Get.put(InscriptionClientInfosController());
  }
}
