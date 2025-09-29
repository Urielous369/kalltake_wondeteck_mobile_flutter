import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/zems/examen_en_cours_screen/controller/examen_en_cours_controller.dart';

class ExamenInProgressBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ExamenInProgressController());
  }
}