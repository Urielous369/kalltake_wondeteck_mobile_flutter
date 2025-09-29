import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/faq_screen/controller/faq_controller.dart';

class FaqBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FaqController());
  }
}
