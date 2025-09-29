import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/privacy_policy_screen/controller/privacy_policy_controller.dart';

class PrivacyPolicyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PrivacyPolicyController());
  }
}