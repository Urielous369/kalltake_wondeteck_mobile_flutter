import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/accueil_one_container_screen/models/accueil_one_container_model.dart';
import 'package:zpickup_mobile/widgets/custom_bottom_bar.dart';

class AccueilOneContainerController extends GetxController {
  Rx<AccueilOneContainerModel> accueilOneContainerModelObj =
      AccueilOneContainerModel().obs;

  Rx<BottomBarEnum> type = BottomBarEnum.Accueil.obs;
  final userSession = Get.find<UserSessionServiceInjected>();

  @override
  void onReady() {
    super.onReady();
    if(Get.arguments.length>0){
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
