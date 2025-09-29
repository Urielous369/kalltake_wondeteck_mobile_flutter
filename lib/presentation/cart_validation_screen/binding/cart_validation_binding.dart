import '../controller/cart_validation_controller.dart';
import 'package:get/get.dart';

class CartValidationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CartValidationController());
  }
}
