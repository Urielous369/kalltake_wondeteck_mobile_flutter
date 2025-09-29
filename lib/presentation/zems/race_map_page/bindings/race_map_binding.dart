import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/zems/race_map_page/controller/race_map_controller.dart';

class RaceMapBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RaceMapController());
  }
}