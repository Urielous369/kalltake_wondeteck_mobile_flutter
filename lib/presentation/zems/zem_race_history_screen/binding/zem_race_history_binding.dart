import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/notifications_screen/controller/notifications_controller.dart';
import 'package:zpickup_mobile/presentation/zems/zem_race_history_screen/controller/zem_race_history_controller.dart';

class ZemRaceHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ZemRaceHistoryController());
    Get.lazyPut(() => NotificationsController());
  }
}