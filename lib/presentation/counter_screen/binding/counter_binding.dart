import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/counter_screen/controller/counter_controller.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';

class CounterBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => CounterController());
    Get.lazyPut(() => ProfilController());
  }
}