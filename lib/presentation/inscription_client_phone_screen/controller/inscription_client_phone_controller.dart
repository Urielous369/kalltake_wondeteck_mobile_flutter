import 'package:flutter/material.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/inscription_client_phone_screen/models/inscription_client_phone_model.dart';
import 'package:get_storage/get_storage.dart';

import '../../../data/apiClient/api_client.dart';
import '../../../data/functions/Functions.dart';
import '../../../data/models/country.dart';

class InscriptionClientPhoneController extends GetxController {
  Rx<InscriptionClientPhoneModel> inscriptionClientPhoneModelObj =
      InscriptionClientPhoneModel().obs;

  final apiClient = ApiClient();
  final storage = GetStorage();

  RxBool is_checked = false.obs;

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
  }

  onSelected(dynamic value) {
    dropDownValueCountry.value = value;
  }

  void doSomething() async {
    btnController.stop();
  }

  signUp() async {
    btnController.start();

    dynamic map = {
      "phone_number":
      dropDownValueCountry.value.name + phoneNumberController.text
    };

    try {
      // Vérifier d'abord si le numéro existe déjà
      dynamic usersResponse = await apiClient.getFromApi(usersUrl);

      if (usersResponse["result"] != null) {
        List<dynamic> users = usersResponse["result"];
        var existingUser = users.firstWhere(
              (user) =>
          user["phone_number"] == map["phone_number"] &&
              (user["deleted_at"] == null || user["deleted_at"].toString() == "null"),
          orElse: () => null,
        );

        if (existingUser != null) {
          // Cas 1: L'utilisateur a un code de vérification (doit valider son code)
          if (existingUser["verification_code"] != null &&
              existingUser["verification_code"].toString() != "null" &&
              existingUser["verification_code"].toString().isNotEmpty) {

            appSnackBar("info", "Information",
                "Une inscription précédente a été détectée. Veuillez saisir le code de vérification.");

            await Future.delayed(Duration(milliseconds: 500));

            Get.toNamed(AppRoutes.validationCodeScreen,
                arguments: {...map, "existing_code": true},
                parameters: {"phone_number": map["phone_number"]});
            btnController.stop();
            return;
          }

          // Cas 2: L'utilisateur a validé son code mais n'a pas terminé ses informations (pas de nom/prénom)
          else if ((existingUser["verification_code"] == null ||
              existingUser["verification_code"].toString() == "null" ||
              existingUser["verification_code"].toString().isEmpty) &&
              (existingUser["firstname"] == null ||
                  existingUser["firstname"].toString() == "null" ||
                  existingUser["firstname"].toString().isEmpty ||
                  existingUser["lastname"] == null ||
                  existingUser["lastname"].toString() == "null" ||
                  existingUser["lastname"].toString().isEmpty)) {

            appSnackBar("info", "Information",
                "Une inscription précédente a été détectée. Veuillez compléter vos informations.");

            await Future.delayed(Duration(milliseconds: 500));

            Get.toNamed(AppRoutes.inscriptionClientInfosScreen,
                arguments: [existingUser["_id"], {...map, "existing_code": false}],
                parameters: {"phone_number": map["phone_number"]});
            btnController.stop();
            return;
          }

          // Cas 3: L'utilisateur existe et a terminé son inscription (nom et prénom renseignés)
          else if (existingUser["firstname"] != null &&
              existingUser["firstname"].toString() != "null" &&
              existingUser["firstname"].toString().isNotEmpty &&
              existingUser["lastname"] != null &&
              existingUser["lastname"].toString() != "null" &&
              existingUser["lastname"].toString().isNotEmpty) {

            appSnackBar("error", "Erreur",
                "Ce numéro de téléphone est déjà associé à un compte.");
            btnController.stop();
            return;
          }

          // Cas 4: Autres cas - sécurité par défaut
          else {
            appSnackBar("error", "Erreur",
                "Ce numéro de téléphone est déjà associé à un compte.");
            btnController.stop();
            return;
          }
        }
      }

      // Si le numéro n'existe pas, procéder à l'inscription normale
      dynamic response = await apiClient.postFromApi(signUpWithPhoneUrl, map);

      if (response["result"] != null) {
        // Stocker le numéro de téléphone
        await storage.write('phone_number', map["phone_number"]);

        appSnackBar("success", "title_msg_succes".tr,
            "${'code_envoye_sur_le'.tr + " " + phoneNumberController.text}");
        Get.toNamed(AppRoutes.validationCodeScreen,
            arguments: map, parameters: {"phone_number": map["phone_number"]});
        btnController.stop();
        return;
      }
      else if (response['error'] == "Internal server error") {
        dynamic verificationResponse =
        await apiClient.postFromApi(verifyPhoneUrl, map);
        if (verificationResponse['result'] != null) {
          appSnackBar("success", "title_msg_succes".tr,
              "${'code_envoye_sur_le'.tr + " " + phoneNumberController.text}");
          Get.toNamed(AppRoutes.validationCodeScreen,
              arguments: {...map, "existing_code": true},
              parameters: {"phone_number": map["phone_number"]});
          btnController.stop();
          return;
        }
      }
      else {
        appSnackBar("error", "title_msg_oups".tr, response["error"]);
        btnController.stop();
        return;
      }

    } catch (e) {
      appSnackBar("error", "Erreur", "Une erreur s'est produite. Veuillez réessayer.");
      btnController.stop();
      return;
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
      /* {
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
      }, */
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