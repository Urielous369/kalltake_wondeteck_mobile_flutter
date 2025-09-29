import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/choose_type_account_screen/models/choose_type_account_model.dart';

class ChooseTypeAccountController extends GetxController {
  Rx<ChooseTypeAccountModel> chooseTypeAccountModelObj =
      ChooseTypeAccountModel().obs;

  RxString choose_type_account = typeAccountClient.obs;
  final userSession = Get.find<UserSessionServiceInjected>();

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
