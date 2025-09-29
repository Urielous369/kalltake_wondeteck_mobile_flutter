import 'package:zpickup_mobile/presentation/notification_detail_screen/controller/notification_detail_controller.dart';

import '../controller/notifications_controller.dart';
import 'package:get/get.dart';

class NotificationsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NotificationsController());
    Get.lazyPut(() => NotificationDetailController());
  }
}
