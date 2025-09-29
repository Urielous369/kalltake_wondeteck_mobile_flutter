import 'package:get/get.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/zems/devenir_zem_acceuil_screen/model/devenir_zem_acceuil_model.dart';
import 'package:zpickup_mobile/routes/app_routes.dart';

class BecomeZemWelcomeController extends GetxController {
  Rx<BecomeZemWelcomeModel> becomeZemWelcomeModelObj =
      BecomeZemWelcomeModel().obs;
  final userSessionServiceInjected = Get.find<UserSessionServiceInjected>();

  RxString type_account = ''.obs;
  RxBool isAlreadyZem = false.obs;
  RxString zemId = ''.obs;
  final RxBool isLoading = false.obs;

  final apiClient = ApiClient();

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> createTemporaryZem() async {
    isLoading.value = true;
    try {
      dynamic map = {"is_temporal": true};

      dynamic response = await apiClient.postFromApi(createTemporalZemUrl, map);

      if (response['result'] != null) {
        appSnackBar("success", "title_msg_succes".tr,
            "Le code conducteur est créé temporairement");

        print("RETOUR DE LA CREATION TEMPORAIRE DE ZEM: ${response['result']}");

        Get.offNamedUntil(AppRoutes.splashScreen, (route) => false);
      } else {
        appSnackBar("error", "title_msg_oups".tr,
            response["error"] ?? 'qqch_s\'est_mal_passe'.tr);
      }
    } catch (e) {
      appSnackBar("error", "title_msg_oups".tr, 'qqch_s\'est_mal_passe'.tr);
      print("Erreur lors du renvoi du code: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
