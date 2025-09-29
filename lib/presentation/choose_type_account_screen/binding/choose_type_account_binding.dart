import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';

import '../controller/choose_type_account_controller.dart';
import 'package:get/get.dart';

class ChooseTypeAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChooseTypeAccountController());
    Get.lazyPut(() => UserSessionServiceInjected());
  }
}
