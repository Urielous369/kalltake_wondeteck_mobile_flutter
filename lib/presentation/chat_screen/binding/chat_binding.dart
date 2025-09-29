import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/chat_screen/controller/chat_controller.dart';

class ChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChatController());
  }
}
