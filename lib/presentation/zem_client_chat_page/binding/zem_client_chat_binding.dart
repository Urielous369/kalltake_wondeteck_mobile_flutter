import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/zem_client_chat_page/controller/zem_chat_page_controller.dart';

class ZemClientChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ZemClientChatController());
  }
}