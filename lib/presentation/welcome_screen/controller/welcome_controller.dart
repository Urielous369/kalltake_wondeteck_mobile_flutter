import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/welcome_screen/models/welcome_model.dart';

import '../../../app/getxservice/UserSessionServiceInjected.dart';

class WelcomeController extends GetxController {
  Rx<WelcomeModel> welcomeModelObj = WelcomeModel().obs;
  final userSessionServiceInjected = Get.find<UserSessionServiceInjected>();

  RxString type_account = "".obs;

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  updateDefaultData() async {
    //await saveSharedPref(prefChooseWithoutLoginTypeAccount, typeAccountClient);
    /*userSessionServiceInjected.choose_without_login_type_account.value =
        typeAccountClient;*/
    //Get.toNamed(AppRoutes.accueilScreen);
  }
}
