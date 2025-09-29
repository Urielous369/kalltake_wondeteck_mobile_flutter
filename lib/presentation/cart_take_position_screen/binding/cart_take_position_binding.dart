import '../controller/cart_take_position_controller.dart';
import 'package:get/get.dart';

class CartTakePositionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CartTakePositionController());
  }
}
