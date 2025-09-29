import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/cart_validation_screen/models/cart_validation_model.dart';

class CartValidationController extends GetxController {
  Rx<CartValidationModel> cartValidationModelObj = CartValidationModel().obs;

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
