import 'package:get/get.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_one_container_screen/model/acceuil_zem_one_container_model.dart';
import 'package:zpickup_mobile/widgets/zem_custom_bottom_bar.dart';

class AccueilZemOneContainerController extends GetxController {
  Rx<AccueilZemOneContainerModel> accueilZemOneContainerModelObj =
      AccueilZemOneContainerModel().obs;

  Rx<ZemBottomBarEnum> type = ZemBottomBarEnum.AccueilZem.obs;
  final userService = Get.find<UserSessionServiceInjected>();

  @override
  void onReady() {
    super.onReady();
    if (Get.arguments.length > 0) {
      type.value = Get.arguments[0];
    }
  }

  @override
  void onClose() {
    super.onClose();
  }

  @override
  void onInit() {}
}
