import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/infos_screen/models/infos_model.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as path;
import 'package:dio/dio.dart' as Dio;

import '../../../app/getxservice/UserSessionServiceInjected.dart';

class InfosController extends GetxController {
  TextEditingController group121Controller = TextEditingController();
  TextEditingController group122Controller = TextEditingController();
  TextEditingController group123Controller = TextEditingController();
  TextEditingController group124Controller = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();

  Rx<InfosModel> infosModelObj = InfosModel().obs;

  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();

  var user = {}.obs;

  final apiClient = ApiClient();

  final RoundedLoadingButtonController btnController =
      RoundedLoadingButtonController();

  RxBool loading = true.obs;
  RxBool isUploadingImage = false.obs;

  RxBool isPasswordVisible = false.obs;
  RxBool isConfPasswordVisible = false.obs;

  final Rx<File?> profileImage = Rx<File?>(null);
  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    getUserConnectedUserInfo();

    group121Controller.text = user.value["firstname"] ?? "";
    group122Controller.text = user.value["lastname"] ?? "";
    emailController.text = user.value["email_address"] ?? "";
    phoneController.text = user.value["phone_number"] ?? "";
    ever(user, (_) {
      group121Controller.text = user["firstname"] ?? "";
      group122Controller.text = user["lastname"] ?? "";
      emailController.text = user["email_address"] ?? "";
      phoneController.text = user["phone_number"] ?? "";
    });
  }

  @override
  void onReady() {
    super.onReady();
    group121Controller.text = user.value["firstname"] ?? "";
    group122Controller.text = user.value["lastname"] ?? "";
    emailController.text = user.value["email_address"] ?? "";
    phoneController.text = user.value["phone_number"] ?? "";
  }

  @override
  void onClose() {
    super.onClose();
    group121Controller.dispose();
    group122Controller.dispose();
    group123Controller.dispose();
    group124Controller.dispose();
    emailController.dispose();
    phoneController.dispose();
    pinCodeController.dispose();
  }

  void doSomething() async {
    btnController.stop();
  }

  // Méthode pour prendre une photo avec la caméra
  Future<void> pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        _saveImage(image);
      }
    } catch (e) {
      print('Erreur lors de la prise de photo : $e');
    }
  }

  // Méthode pour choisir une image depuis la galerie
  Future<void> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        _saveImage(image);
      }
    } catch (e) {
      print('Erreur lors de la sélection de l\'image : $e');
    }
  }

  // Méthode pour sauvegarder l'image dans un fichier
  void _saveImage(XFile image) async {
    final fileName =
        '${path.basenameWithoutExtension(image.name)}-${DateTime.now().millisecondsSinceEpoch}.${path.extension(image.name)}';
    final tempDir = await getTemporaryDirectory();
    final filePath = path.join(tempDir.path, fileName);
    final file = await File(image.path).copy(filePath);

    profileImage.value = file;
    print('Chemin de l\'image : $filePath');

    // Appel automatique de l'upload
    await userImageUpload();
  }

  Future<void> userImageUpload() async {
    final userId = userSessionServiceInjected.user['_id'];

    if (profileImage.value == null) {
      appSnackBar("error", "Erreur", "Aucune image sélectionnée");
      return;
    }

    isUploadingImage.value = true;

    Dio.FormData formData = Dio.FormData.fromMap({
      "user_profile_image": await Dio.MultipartFile.fromFile(
          profileImage.value!.path,
          filename: path.basename(profileImage.value!.path)),
    });

    String uploadImageUrl = '$completeRegistrationUrl/$userId';

    print('Envoi de l\'image vers : $uploadImageUrl');
    print('Données envoyées : $formData');

    try {
      dynamic response =
          await apiClient.patchWithFileFromApi(uploadImageUrl, formData);
      if (response['result'] != null) {
        if (response["result"].containsKey("errors")) {
          appSnackBar("error", "Erreur", "L'image n'a pas été enregistrée");
        } else {
          appSnackBar("success", "Succès", "Image téléchargée avec succès");
          await getUserConnectedUserInfo();
        }
      } else {
        appSnackBar("error", "Erreur", "L'image n'a pas été enregistrée");
      }
    } catch (e) {
      print('Erreur lors de l\'upload : $e');
      appSnackBar(
          "error", "Erreur", "Une erreur est survenue lors de l'upload");
    }
    finally {
      isUploadingImage.value = false;
    }
  }

  Future<void> getUserConnectedUserInfo() async {
    final apiClient = ApiClient();
    try {
      loading.value = true;
      var response = await apiClient.getFromApi(getConnectedUserUrl);

      if (response != null && response["result"] != null) {
        if (response["result"].containsKey("errors")) {
          appSnackBar(
              "error", "find_user_failed".tr, response["result"]["errors"][0]);
        } else {
          loading.value = false;
          user.value = response["result"];
        }
      } else {
        appSnackBar("error", "find_user_title".tr, "find_user_failed".tr);
        Get.offNamedUntil(AppRoutes.welcomeScreen, (route) => false);
      }
    } catch (e) {
      appSnackBar("error", "find_user_failed".tr, e.toString());
      debugPrint("error message :::::::: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }

  /// Met à jour les informations d'identité de l'utilisateur
  updatePassword() async {
    // Vérification du mot de passe (si défini)
    if (group123Controller.text.isNotEmpty) {
      if (group123Controller.text != group124Controller.text) {
        appSnackBar(
          "error",
          "update_user_failed".tr,
          "msg_conf_password_error".tr,
        );
        btnController.stop();
        return;
      }
    }

    // Préparation des données de mise à jour
    Map<String, dynamic> map = {
      // "email_address": emailController.text.isEmpty ? null : emailController.text,
      "password":
          group123Controller.text.isEmpty ? null : group123Controller.text,
    };

    try {
      // Requête de mise à jour
      var response = await apiClient.patchFromApi(
          resetPasswordUrl + '/${user.value["_id"]}', map);

      // Vérification de la réponse
      if (response["result"] != null &&
          !response["result"].containsKey("errors")) {
        // Mise à jour réussie, récupération de l'utilisateur actualisé

        var userResponse = await apiClient.getFromApi(getConnectedUserUrl);
        userSessionServiceInjected.user = userResponse["result"];
        userSessionServiceInjected.profil.value = userResponse["result"];
        user.value = userSessionServiceInjected.user;

        // Notification de succès

        appSnackBar("success", "update_user_title".tr, "update_password_ok".tr);
      } else {
        // Erreur de mise à jour

        appSnackBar("error", "update_user_failed".tr, response["error"]);
      }
    } catch (e) {
      // Gestion des exceptions de requête

      appSnackBar("error", "update_user_failed".tr, e.toString());
    } finally {
      // Arrêter le bouton de chargement

      btnController.stop();
    }
  }

  putPinCode() async {
    try {
      String putPinCodeUrl = '$completeRegistrationUrl/${user.value["_id"]}';
      Map<String, dynamic> map = {
        code_pin: pinCodeController.value.text,
      };

      var response = await apiClient.patchFromApi(putPinCodeUrl, map);

      // Arrêter le loading button après la requête
      btnController.stop();

      // Traitement de la réponse
      if (response["result"] != null) {
        if (response["result"].containsKey("errors")) {
          // Cas d'erreur
          appSnackBar(
              "error", "update_user_failed".tr, response["result"]["errors"][0]);
        } else {
          // Cas de succès
          appSnackBar("success", "update_user_title".tr, "Code pin mis à jour");

          // Attendre un petit délai pour que l'utilisateur voit le message
          await Future.delayed(Duration(seconds: 2));

          // Fermer le bottom sheet
          Get.back();

          // Appeler doSomething() après la fermeture si nécessaire
          doSomething();
        }
      } else {
        // Cas d'erreur réseau/serveur
        appSnackBar("error", "update_user_failed".tr, response["error"]);
      }
    } catch (e) {
      // Gestion des exceptions
      btnController.stop();
      appSnackBar("error", "update_user_failed".tr, "Une erreur est survenue");
      print("Erreur dans putPinCode: $e");
    }
  }

  goBack() async {
    await getUserConnectedUserInfo();
    Get.back();
  }
}
