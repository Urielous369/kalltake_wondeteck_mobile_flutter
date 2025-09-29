import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/validation_code_screen/models/validation_code_model.dart';
import 'package:flutter/material.dart';

import '../../../data/apiClient/api_client.dart';
import '../../../data/functions/Functions.dart';

class ForgotPasswordValidationCodeController extends GetxController {
  Rx<TextEditingController> otpController = TextEditingController().obs;

  Rx<ValidationCodeModel> validationCodeModelObj = ValidationCodeModel().obs;
  final RoundedLoadingButtonController btnController =
  RoundedLoadingButtonController();

  RxString phoneNumber = "".obs;

  @override
  void codeUpdated() {
    otpController.value.text = code;
  }

  @override
  void onInit() {
    super.onInit();
    //listenForCode();
    phoneNumber.value = Get.parameters["phone_number"] ?? Get.arguments["phone_number"];
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void doSomething() async {
    btnController.stop();
  }

  var userId;

  validation() async {
    final apiClient = ApiClient();

    dynamic map = {
      "phone_number": phoneNumber.value,
      "verification_code": otpController.value.text,
    };

    dynamic response = await apiClient.postFromApi(verifyCodeUrl, map);
    if (response['result'] != null) {
      appSnackBar("success", "title_msg_succes".tr, "${'numero_verifie'.tr}");
      userId = response['result']['userId'];
      print("ID USER : ${userId}");

      Get.toNamed(AppRoutes.forgotPasswordScreen, arguments: [userId]);
    } else {
      appSnackBar("error", "title_msg_oups".tr, "${'qqch_s\'est_mal_passe'.tr}");
    }
    btnController.stop();
  }
}
