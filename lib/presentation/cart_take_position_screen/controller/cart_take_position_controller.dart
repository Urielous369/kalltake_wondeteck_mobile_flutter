import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/cart_take_position_screen/models/cart_take_position_model.dart';

class CartTakePositionController extends GetxController {
  Rx<CartTakePositionModel> cartTakePositionModelObj =
      CartTakePositionModel().obs;

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
