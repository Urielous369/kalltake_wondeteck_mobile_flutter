import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/forgot_password_phone_screen/controller/forgot_password_phone_controller.dart';

class ForgotPasswordPhoneBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ForgotPasswordPhoneController());
  }
}