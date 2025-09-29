import '../controller/inscription_client_phone_controller.dart';
import 'package:get/get.dart';

class InscriptionClientPhoneBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => InscriptionClientPhoneController());
  }
}
