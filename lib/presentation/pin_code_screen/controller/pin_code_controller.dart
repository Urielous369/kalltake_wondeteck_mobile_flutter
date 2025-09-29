import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/inscription_client_infos_screen/controller/inscription_client_infos_controller.dart';
import 'package:zpickup_mobile/presentation/pin_code_screen/model/pin_code_model.dart';
import 'package:zpickup_mobile/routes/app_routes.dart';

class PinCodeController extends GetxController {
  TextEditingController pinController = TextEditingController();

  Rx<PinCodeModel> pinCodeModelObj = PinCodeModel().obs;

  final RoundedLoadingButtonController btnController = RoundedLoadingButtonController();

  InscriptionClientInfosController infosController = InscriptionClientInfosController();

  dynamic parameters = [];

  final apiClient = ApiClient();

  void codeUpdated() {
    pinController.text = code_pin;
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    parameters = Get.arguments;
    userId = Get.arguments[0];
    print("ID USER: $userId");
  }

  @override
  void onClose() {
    super.onClose();
    pinController.dispose();
  }

  void doSomething() async {
    btnController.stop();
  }

  var userId;

  putPinCode() async {
    var user_id = Get.arguments[0].toString();
    btnController.stop();

    String putPinCodeUrl = '$completeRegistrationUrl/' + user_id;
    Map<String, dynamic> map = {
      code_pin: pinController.value.text,
    };

    var response = await apiClient.patchFromApi(putPinCodeUrl, map);
    doSomething();

    if (response["result"] != null) {
      if (response["result"].containsKey("errors")) {
        appSnackBar(
            "error", "update_user_failed".tr, response["result"]["errors"][0]);
      } else {
        appSnackBar("success", "update_user_title".tr, "update_user_infos_ok".tr);
        Get.offNamedUntil(
            AppRoutes.inscriptionSucessScreen, (route) => false);
      }
    } else {
      appSnackBar("error", "update_user_failed".tr, response["error"]);
    }
  }
}