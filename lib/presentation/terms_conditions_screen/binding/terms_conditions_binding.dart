import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/privacy_policy_screen/controller/privacy_policy_controller.dart';
import 'package:zpickup_mobile/presentation/terms_conditions_screen/controller/terms_conditions_controller.dart';

class TermsConditionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TermsConditionsController());
  }
}