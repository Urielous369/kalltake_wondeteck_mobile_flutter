import 'dart:async';

import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/validation_code_screen/models/validation_code_model.dart';
import 'package:flutter/material.dart';

import '../../../data/apiClient/api_client.dart';
import '../../../data/functions/Functions.dart';

class ValidationCodeController extends GetxController {
  Rx<TextEditingController> otpController = TextEditingController().obs;

  Rx<ValidationCodeModel> validationCodeModelObj = ValidationCodeModel().obs;
  final RoundedLoadingButtonController btnController =
      RoundedLoadingButtonController();

  RxString phoneNumber = "".obs;

  RxInt remainingTime = 120.obs; // 2 minutes = 120 secondes
  Timer? _timer;
  RxBool canResendCode = false.obs;
  RxInt resendAttempts = 0.obs;

  @override
  void onInit() {
    super.onInit();
   // listenForCode();
    phoneNumber.value =
        Get.parameters["phone_number"] ?? Get.arguments["phone_number"];
    if (Get.arguments["existing_code"] == true) {
      appSnackBar("info", "Information",
          "Nous avons détecté une inscription précédente inachevée. Veuillez saisir le code de vérification qui vous a été envoyé.");
    }
    startTimer();
    initSmsListener();
  }

  @override
  void onReady() {
   // super.onReady();
  }

  @override
  void onClose() {
    // Annuler le timer quand le contrôleur est fermé
   // unregisterListener();
    _timer?.cancel();
    super.onClose();
  }

  void initSmsListener() async {
    try {
     /* // Obtenir la signature de l'application
      final appSignature = await SmsAutoFill().getAppSignature;
      print("App Signature: $appSignature");*/

      // Démarrer l'écoute des SMS
      /*await SmsAutoFill().listenForCode;*/
    } catch (e) {
      print("Erreur lors de l'initialisation de l'écoute SMS: $e");
    }
  }

  @override
  void codeUpdated() {
    // Cette méthode est appelée quand un code est détecté
    if (code.length == 6) {
      // Vérifier si le code a la bonne longueur
      otpController.value.text = code;
      // Optionnel : valider automatiquement le code
      validation();
    }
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

      Get.toNamed(AppRoutes.inscriptionClientInfosScreen, arguments: [userId]);
    } else {
      appSnackBar(
          "error", "title_msg_oups".tr, "${'qqch_s\'est_mal_passe'.tr}");
    }
    btnController.stop();
  }

  void startTimer() {
    // Arrêter le timer précédent s'il existe
    _timer?.cancel();

    // Réinitialiser à 120 secondes
    remainingTime.value = 120;
    canResendCode.value = false;

    // Démarrer un nouveau timer
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (remainingTime.value > 0) {
        remainingTime.value--;
      } else {
        // Quand le temps est écoulé
        timer.cancel();
        canResendCode.value = true;
      }
    });
  }

  void resendCode() async {
    final apiClient = ApiClient();
    // Vérifier si on peut renvoyer le code
    if (resendAttempts.value < 2) {
      try {
        // Préparation des données
        dynamic map = {"phone_number": phoneNumber.value};

        // Appel à l'API pour renvoyer le code
        dynamic response = await apiClient.postFromApi(verifyPhoneUrl, map);

        if (response["result"] != null) {
          // Succès
          appSnackBar("success", "title_msg_succes".tr,
              "${'code_envoye_sur_le'.tr + " " + phoneNumber.value}");

          // Incrémenter le nombre de tentatives
          resendAttempts.value++;

          // Redémarrer le timer
          startTimer();
        } else {
          // Erreur
          appSnackBar("error", "title_msg_oups".tr,
              response["error"] ?? 'qqch_s\'est_mal_passe'.tr);
        }
      } catch (e) {
        // Gestion des erreurs
        appSnackBar("error", "title_msg_oups".tr, 'qqch_s\'est_mal_passe'.tr);
        print("Erreur lors du renvoi du code: $e");
      }
    } else {
      // Désactiver complètement la possibilité de renvoyer le code après 2 tentatives
      canResendCode.value = false;

      // Informer l'utilisateur
      appSnackBar(
          "warning", "title_msg_attention".tr, "msg_nombre_max_tentatives".tr);
    }
  }
}
