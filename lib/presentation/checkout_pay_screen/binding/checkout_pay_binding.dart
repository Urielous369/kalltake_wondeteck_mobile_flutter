import '../controller/checkout_pay_controller.dart';
import 'package:get/get.dart';

class CheckoutPayBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CheckoutPayController());
  }
}
