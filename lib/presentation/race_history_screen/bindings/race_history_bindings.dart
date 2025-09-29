import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/notifications_screen/controller/notifications_controller.dart';
import 'package:zpickup_mobile/presentation/race_history_screen/controller/race_history_controller.dart';

class RaceHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RaceHistoryController>(() => RaceHistoryController());
    Get.lazyPut(() => NotificationsController());
  }
}