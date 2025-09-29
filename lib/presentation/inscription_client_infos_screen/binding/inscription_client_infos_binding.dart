import '../controller/inscription_client_infos_controller.dart';
import 'package:get/get.dart';

class InscriptionClientInfosBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => InscriptionClientInfosController());
  }
}
