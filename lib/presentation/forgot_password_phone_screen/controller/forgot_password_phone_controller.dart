import 'package:flutter/material.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/forgot_password_phone_screen/model/forgot_password_phone_model.dart';

import '../../../data/apiClient/api_client.dart';
import '../../../data/functions/Functions.dart';
import '../../../data/models/country.dart';

class ForgotPasswordPhoneController extends GetxController {
  Rx<ForgotPasswordPhoneModel> forgotPasswordPhoneModelObj =
      ForgotPasswordPhoneModel().obs;

  final countries = <Country>[].obs;
  final dropDownValueCountry = Country(id: "1", name: "name", image: "").obs;
  RxBool loadingCountry = true.obs;

  TextEditingController phoneNumberController = TextEditingController();
  final RoundedLoadingButtonController btnController =
  RoundedLoadingButtonController();

  RxString type_account = "".obs;

  @override
  void onReady() {
    super.onReady();
    type_account.value = Get.arguments[0];
    fetchCountry();
  }

  @override
  void onClose() {
    super.onClose();
    phoneNumberController.dispose();
  }

  onSelected(dynamic value) {
    dropDownValueCountry.value = value;
  }

  void doSomething() async {
    btnController.stop();
  }

  sendPhoneNumber() async {
    final apiClient = ApiClient();

    dynamic map = {
      "phone_number":
      dropDownValueCountry.value.name + phoneNumberController.text
    };

    dynamic response = await apiClient.postFromApi(verifyPhoneUrl, map);
    if (response["result"] != null) {
      appSnackBar("success", "title_msg_succes".tr,
          "${'code_envoye_sur_le '.tr + phoneNumberController.text}");
      Get.toNamed(AppRoutes.forgotPasswordValidationCodeScreen,
          arguments: map, parameters: {"phone_number": map["phone_number"]});
    } else {
      appSnackBar("error", "title_msg_oups".tr, 'msg_num_ro_de_t_l_phone_incorrect'.tr);
    }
    btnController.stop();
  }

  fetchCountry() {
    loadingCountry.value = true;
    dynamic jsonCountries = [
      {
        "id": "1",
        "image": ImageConstant.imgImage1,
        "name": "+229",
        "selected": true
      },
      {
        "id": "2",
        "image": ImageConstant.imgFlagFr,
        "name": "+33",
        "selected": false
      },
      {
        "id": "3",
        "image": ImageConstant.imgFlagUsa,
        "name": "+1",
        "selected": false
      },
    ];
    countries.value =
        (jsonCountries as List).map((i) => Country.fromJson(i)).toList();
    if (countries.value.length > 0) {
      dropDownValueCountry.value = countries.value[0];
      onSelected(dropDownValueCountry.value);
    }
    loadingCountry.value = false;
  }
}
