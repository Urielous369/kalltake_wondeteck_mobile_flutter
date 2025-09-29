import '../controller/infos_controller.dart';
import 'package:get/get.dart';

class InfosBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => InfosController());
  }
}
