import 'package:zpickup_mobile/presentation/forgot_password_validation_code_screen/controller/forgot_pwd_validation_code_controller.dart';


import 'package:get/get.dart';

class ForgotPwdValidationCodeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ForgotPasswordValidationCodeController());;
  }
}
