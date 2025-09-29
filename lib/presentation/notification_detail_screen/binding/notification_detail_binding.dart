import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/notification_detail_screen/controller/notification_detail_controller.dart';

class NotificationDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NotificationDetailController());
  }
}