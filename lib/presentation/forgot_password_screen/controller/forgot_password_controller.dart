import 'package:flutter/material.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/data/models/country.dart';
import 'package:zpickup_mobile/presentation/forgot_password_screen/model/forgot_password_model.dart';

class ForgotPasswordController extends GetxController {
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmNewPasswordController = TextEditingController();

  Rx<ForgotPasswordModel> forgotPasswordModelObj = ForgotPasswordModel().obs;

  final RoundedLoadingButtonController btnController =
  RoundedLoadingButtonController();

  final countries = <Country>[].obs;
  final dropDownValueCountry = Country(id: "1", name: "name", image: "").obs;
  RxBool loadingCountry = true.obs;

  RxBool isNewPasswordVisible = false.obs;
  RxBool isConfirmNewPasswordVisible = false.obs;

  dynamic parameters = [];

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    parameters = Get.parameters;
  }

  @override
  void onClose() {
    super.onClose();
    newPasswordController.dispose();
    confirmNewPasswordController.dispose();
  }

  void doSomething() async {
    btnController.stop();
  }

  updatePassword() async {

    final apiClient = ApiClient();
    String user_id = Get.arguments[0].toString();
    String updateUserPasswordUrl = '$resetPasswordUrl/' + user_id;
    dynamic map = {
      "password": newPasswordController.text
    };
    dynamic response = await apiClient.patchFromApi(updateUserPasswordUrl, map);
    doSomething();
    if (response['result'] != null) {
      if (response["result"].containsKey("errors")) {
        appSnackBar(
            "error", "update_user_failed".tr, response["result"]["errors"][0]);
      } else {
        appSnackBar("success", "update_user_title".tr, response['result']['message']);
        Get.offNamedUntil(AppRoutes.welcomeScreen, (route) => false);
      }
    } else {
      appSnackBar("error", "update_user_failed".tr, response["error"]);
    }
    btnController.stop();
  }
}