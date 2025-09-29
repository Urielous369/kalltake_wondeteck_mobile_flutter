
import 'package:get/get.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';

import '../../../core/constants/constants.dart';
import '../../../data/functions/Functions.dart';
import '../../../routes/app_routes.dart';

class DeleteAccountBottomSheetController extends GetxController{

  final apiClient = ApiClient();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }

  deleteAccount() async {
    final response = await apiClient.deleteFromApi(deleteAccountUrl);
    print("delete response : " + response.toString());
    if (response['result'] != null) {
      await removeSharedPref(prefToken);
      Get.offNamedUntil(AppRoutes.welcomeScreen, (route) => false);
    } else {
      appSnackBar(
        "error",
        "delete_account_failed".tr,
        response['error'] ?? "Une erreur est survenue"
      );
    }
  }
}