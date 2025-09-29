import 'dart:io';

import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/profil_screen/models/profil_model.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:dio/dio.dart' as Dio;

import '../../../app/getxservice/UserSessionServiceInjected.dart';

class ProfilController extends GetxController {
  Rx<ProfilModel> profilModelObj = ProfilModel().obs;

  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();
  final apiClient = ApiClient();

  var userProfil = {}.obs;
  var zemStatus = {}.obs;
  var raceStatus = {}.obs;

  var userId = {}.obs;
  var userZemId = {}.obs;
  RxBool loading = true.obs;
  RxBool isUploadingImage = false.obs;

  final Rx<File?> profileImage = Rx<File?>(null);
  final ImagePicker _picker = ImagePicker();

  // final RxBool loading = false.obs;
  // final RxMap userProfil = {}.obs;

  ProfilController();

  @override
  void onInit() {
    super.onInit();
    getUserConnectedUserInfo();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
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
    } finally {
      isUploadingImage.value = false;
    }
  }

  Future<void> getUserConnectedUserInfo() async {
    try {
      loading.value = true;
      var response = await apiClient.getFromApi(getConnectedUserUrl);

      if (response != null && response["result"] != null) {
        if (response["result"].containsKey("errors")) {
          appSnackBar(
              "error", "find_user_failed".tr, response["result"]["errors"][0]);
        } else {
          loading.value = false;
          userProfil.value = response["result"];
          if (userProfil.value["user_type"] == "customer") {
            print("USER PROFILE :::::: ${userProfil.value}");
          } else if (userProfil.value["user_type"] == "zem") {
            print("USER ZEM ID :::::: ${userProfil.value['zem']['_id']}");
          }
        }
      } else {
/*
        appSnackBar("error", "find_user_title".tr, "find_user_failed".tr);
*/
      }
    } catch (e) {
      appSnackBar("error", "find_user_failed".tr, e.toString());
      debugPrint("error message :::::::: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }

  Future<void> checkZemStatus() async {
    try {
      loading.value = true;
      var response = await apiClient.getFromApi(becomeZemUrl);

      if (response != null && response.containsKey('result')) {
        List<dynamic> zems = response["result"];

        for (var zem in zems) {
          if (zem['profile_validate_status'] == 'in_progress') {
            Get.toNamed(AppRoutes.becomeZemExamenScreen);
          } else if (zem['profile_validation_status' == 'validated']) {
            createZemCounter();
            print("Page des documents");
            zemStatus.value = response['result'];
          } else {
            print("Soumission rejetée");
          }
        }
      } else {
        appSnackBar("error", "find_user_title".tr, "find_user_failed".tr);
      }
    } catch (e) {
      appSnackBar("error", "find_user_failed".tr, e.toString());
    } finally {
      loading.value = false;
    }
  }

  Future<void> createZemCounter() async {
    userZemId = userProfil.value['zem']['_id'];
    Map<String, dynamic> map = {};
    try {
      loading.value = true;
      var response =
          await apiClient.postFromApi('$createCounterUrl/$userZemId', map);
      if (response != null && response["result"] != null) {
        if (response['result'].constainsKey('errors')) {
          appSnackBar(
              "error", "find_user_failed".tr, response["result"]["errors"][0]);
        } else {
          appSnackBar("success", "Succès", "Vous avez desormais un compteur");
          print("Compteur créé avec succès");
        }
      }
    } catch (e) {
      appSnackBar("error", "find_user_failed".tr, e.toString());
    } finally {
      loading.value = false;
    }
  }
}
