import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/inscription_client_infos_screen/models/inscription_client_infos_model.dart';
import 'package:flutter/material.dart';

import '../../../data/apiClient/api_client.dart';
import '../../../data/functions/Functions.dart';

class InscriptionClientInfosController extends GetxController {
  TextEditingController nomController = TextEditingController();
  TextEditingController prenomController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController referalCodeController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController birthdayController = TextEditingController();

  TextEditingController confPasswordController = TextEditingController();

  TextEditingController pinController = TextEditingController();

  Rx<InscriptionClientInfosModel> inscriptionClientInfosModelObj =
      InscriptionClientInfosModel().obs;

  RxBool is_checked = false.obs;
  RxBool isPasswordVisible = false.obs;
  RxBool isConfPasswordVisible = false.obs;

  final RoundedLoadingButtonController btnController =
  RoundedLoadingButtonController();
  dynamic parameters = [];

  final apiClient = ApiClient();

  void codeUpdated() {
    pinController.text = code_pin;
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    parameters = Get.arguments;
    print("ID USER 2 " + Get.arguments[1].toString());
  }

  @override
  void onClose() {
    super.onClose();
    nomController.dispose();
    prenomController.dispose();
    emailController.dispose();
    addressController.dispose();
    birthdayController.dispose();
    referalCodeController.dispose();
    passwordController.dispose();
    confPasswordController.dispose();
  }

  void doSomething() async {
    btnController.stop();
  }

  var userId;

  Future<bool> checkEmailUniqueness(String email, String currentUserId) async {
    try {
      dynamic usersResponse = await apiClient.getFromApi(usersUrl);

      if (usersResponse["result"] != null) {
        List<dynamic> users = usersResponse["result"];

        var existingUser = users.firstWhere(
              (user) =>
          user["email_address"] != null &&
              user["email_address"].toString().toLowerCase().trim() == email.toLowerCase().trim() &&
              user["_id"].toString() != currentUserId &&
              (user["deleted_at"] == null || user["deleted_at"].toString() == "null"),
          orElse: () => null,
        );

        return existingUser == null;
      }

      return true;
    } catch (e) {
      print("Erreur lors de la vérification de l'email: $e");
      return true;
    }
  }

  updateIdentity() async {
    btnController.start();

    String user_id = Get.arguments[0].toString();
    String emailToCheck = emailController.value.text.trim();

    // Vérifier l'unicité de l'email si un email est fourni
    if (emailToCheck.isNotEmpty) {
      bool isEmailUnique = await checkEmailUniqueness(emailToCheck, user_id);

      if (!isEmailUnique) {
        appSnackBar("error", "Erreur", "Cette adresse email est déjà utilisée par un autre compte.");
        btnController.stop();
        return;
      }
    }

    String updateUserUrl = '$completeRegistrationUrl/' + user_id;
    Map<String, dynamic> map = {
      lastname: nomController.value.text.trim(),
      firstname: prenomController.value.text.trim(),
      adresse: addressController.text.trim(),
      birthday: birthdayController.text.trim(),
      email_address: emailToCheck.isEmpty ? null : emailToCheck,
      referal_code: referalCodeController.value.text.trim(),
      password: passwordController.value.text.trim(),
    };

    try {
      var response = await apiClient.patchFromApi(updateUserUrl, map);

      if (response["result"] != null) {
        if (response["result"].containsKey("errors")) {
          appSnackBar(
              "error", "update_user_failed".tr, response["result"]["errors"][0]);
        } else {
          appSnackBar("success", "update_user_title".tr, "update_user_infos_ok".tr);
          userId = response['result']['_id'];
          print("ID USER FROM INFO : ${userId}");
          saveSharedPref(prefFirstTime, "true");
          Get.toNamed(AppRoutes.pinCodeScreen, arguments: [userId]);
        }
      } else {
        // Gérer les erreurs spécifiques du backend
        String errorMessage = response["error"] ?? "Une erreur est survenue";

        // Vérifier si l'erreur concerne l'unicité de l'email
        if (errorMessage.contains("email") && errorMessage.contains("utilisée")) {
          appSnackBar("error", "Erreur", "Cette adresse email est déjà utilisée par un autre compte.");
        } else {
          appSnackBar("error", "update_user_failed".tr, errorMessage);
        }
      }
    } catch (e) {
      print("Erreur lors de la mise à jour: $e");
      appSnackBar("error", "update_user_failed".tr, "Une erreur est survenue lors de la mise à jour.");
    } finally {
      btnController.stop();
    }
  }
}