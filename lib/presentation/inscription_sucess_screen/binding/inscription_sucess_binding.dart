import '../controller/inscription_sucess_controller.dart';
import 'package:get/get.dart';

class InscriptionSucessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => InscriptionSucessController());
  }
}
