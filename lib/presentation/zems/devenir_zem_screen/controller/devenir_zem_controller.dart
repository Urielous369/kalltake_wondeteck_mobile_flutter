import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';
import 'package:zpickup_mobile/routes/app_routes.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:dio/dio.dart' as Dio;

class BecomeZemController extends GetxController {
  TextEditingController pieceNumberController = TextEditingController();
  TextEditingController ifuNumberController = TextEditingController();
  TextEditingController plateNumberController = TextEditingController();

  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();

  ProfilController controller = Get.put(ProfilController());

  final RxInt currentStep = 0.obs;

  final int totalSteps = 5;

  final RxString selectedDocumentType = ''.obs;
  final RxString documentNumber = ''.obs;
  final Rx<File?> profilePhoto = Rx<File?>(null);
  final Rx<File?> piecePhoto = Rx<File?>(null);
  final Rx<File?> fiscalIdentityPhoto = Rx<File?>(null);
  final Rx<File?> attestationResidencePhoto = Rx<File?>(null);
  final Rx<File?> immatriculationPhoto = Rx<File?>(null);
  final Rx<File?> cardPhoto = Rx<File?>(null);

  final _picker = ImagePicker();

  double get progress => (currentStep.value + 1) / totalSteps;

  bool get isLastStep => currentStep.value == (totalSteps - 1);

  final RoundedLoadingButtonController btnController =
      RoundedLoadingButtonController();

  RxString type_account = ''.obs;
  RxBool isAlreadyZem = false.obs;
  RxString zemId = ''.obs;
  RxBool isSubmitting = false.obs;

  final apiClient = ApiClient();

  @override
  void onInit() {
    super.onInit();
    checkUserType();
  }

  Future<void> checkUserType() async {
    try {
      // Récupérer les informations de l'utilisateur depuis le service
      final user = userSessionServiceInjected.user;

      // Vérifier si l'utilisateur est déjà un ZEM
      if (user != null && user['user_type'] == "zem" && user['zem'] != null) {
        isAlreadyZem.value = true;
        zemId.value = user['zem']['_id'];
        print("Utilisateur est déjà ZEM avec ID: ${zemId.value}");
      } else {
        isAlreadyZem.value = false;
        zemId.value = '';
      }
    } catch (e) {
      print("Erreur lors de la vérification du type d'utilisateur: $e");
      isAlreadyZem.value = false;
      zemId.value = '';
    }
  }

  // Méthode pour prendre une photo avec la caméra
  Future<void> pickImageFromCamera(Rx<File?> imageFile) async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        _saveImage(image, imageFile);
      }
    } catch (e) {
      print('Erreur lors de la prise de photo : $e');
    }
  }

  // Méthode pour choisir une image depuis la galerie
  Future<void> pickImageFromGallery(Rx<File?> imageFile) async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        _saveImage(image, imageFile);
      }
    } catch (e) {
      print('Erreur lors de la sélection de l\'image : $e');
    }
  }

  // Méthode pour sauvegarder l'image dans un fichier et l'affecter à la variable imageFile
  void _saveImage(XFile image, Rx<File?> imageFile) async {
    final fileName =
        '${path.basenameWithoutExtension(image.name)}-${DateTime.now().millisecondsSinceEpoch}.${path.extension(image.name)}';
    final tempDir = await getTemporaryDirectory();
    final filePath = path.join(tempDir.path, fileName);
    final file = await File(image.path).copy(filePath);

    imageFile.value = file;
    print('Chemin de l\'image : $filePath');
  }

  String _getImageUploadPath(File? file) {
    if (file != null) {
      return 'uploads/${path.basename(file.path)}';
    }
    return '';
  }

  void nextStepOrSubmit() {
    if (isSubmitting.value) return; 

    if (!validateCurrentStep()) {
      btnController.stop();
      return;
    }

    if (isLastStep) {
      isSubmitting.value = true;
      submitForm();
    } else {
      nextStep();
      btnController.stop();
    }
  }

  void nextStep() {
    if (currentStep.value < totalSteps - 1) {
      currentStep.value++;
    }
  }

  void previousStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
    } else {
      Get.offAllNamed(AppRoutes.accueilScreen);
    }
  }

  bool validateCurrentStep() {
    switch (currentStep.value) {
      case 0:
        return validateDocumentTypeStep();
      case 1:
        return validateProfilePhotoStep();
      case 2:
        return validateFiscalIdStep();
      case 3:
        return validateResidenceStep();
      case 4:
        return validateImmatriculationStep();
      default:
        return false;
    }
  }

  bool validateDocumentTypeStep() {
    if (selectedDocumentType.value.isEmpty) {
      appSnackBar(
          'error', 'msg_title'.tr, 'info_selectionner_type_document'.tr);
      return false;
    }

    if (pieceNumberController.text.isEmpty) {
      appSnackBar('error', 'msg_title'.tr, 'info_entrer_num_piece'.tr);
      return false;
    }

    if (piecePhoto.value == null) {
      appSnackBar('error', 'msg_title'.tr, 'info_photo_piece'.tr);
      return false;
    }
    return true;
  }

  /* bool validatePiecePhotoStep() {
    if (piecePhoto.value == null) {
      appSnackBar('error', 'msg_title'.tr, 'info_photo_piece'.tr);
      return false;
    }
    return true;
  } */

  bool validateProfilePhotoStep() {
    if (profilePhoto.value == null) {
      appSnackBar('error', 'msg_title'.tr, 'info_photo_profile'.tr);
      return false;
    }
    return true;
  }

  bool validateFiscalIdStep() {
    if (ifuNumberController.text.isEmpty) {
      appSnackBar('error', 'msg_title'.tr, 'Le numéro de l\'IFU est requis');
      return false;
    }

    if (fiscalIdentityPhoto.value == null) {
      appSnackBar('error', 'msg_title'.tr, 'info_ajouter_ifu'.tr);
      return false;
    }
    return true;
  }

  bool validateResidenceStep() {
    return true;
  }

  bool validateImmatriculationStep() {
    if (plateNumberController.text.isEmpty) {
      appSnackBar('error', 'msg_title'.tr, 'Le numéro de la plaque est requis');
      return false;
    }

    if (immatriculationPhoto.value == null) {
      appSnackBar('error', 'msg_title'.tr, 'info_ajouter_photo_plaque'.tr);
      return false;
    }
    return true;
  }

  void submitForm() async {
    try {
      final apiClient = ApiClient();

      Dio.FormData formData = Dio.FormData.fromMap({
        "card_type": selectedDocumentType,
        "card_number": pieceNumberController.text,
        "card_image": await Dio.MultipartFile.fromFile(piecePhoto.value!.path,
            filename: path.basename(piecePhoto.value!.path)),
        "zem_profile_image": await Dio.MultipartFile.fromFile(
            profilePhoto.value!.path,
            filename: path.basename(profilePhoto.value!.path)),
        "image_of_residence_certificate": attestationResidencePhoto.value ==
                null
            ? null
            : await Dio.MultipartFile.fromFile(
                attestationResidencePhoto.value!.path,
                filename: path.basename(attestationResidencePhoto.value!.path)),
        "ifu_number_image": fiscalIdentityPhoto.value == null
            ? null
            : await Dio.MultipartFile.fromFile(fiscalIdentityPhoto.value!.path,
                filename: path.basename(fiscalIdentityPhoto.value!.path)),
        "number_plate": plateNumberController.text,
        "plate_picture": immatriculationPhoto.value == null
            ? null
            : await Dio.MultipartFile.fromFile(immatriculationPhoto.value!.path,
                filename: path.basename(immatriculationPhoto.value!.path)),
      });

      if (isAlreadyZem.value) {
        // Utiliser le PATCH pour mettre à jour le ZEM existant
        dynamic response = await apiClient.patchWithFileFromApi(
            "$updateTemporalZemDocumentsUrl/${zemId.value}", formData);
        if (response['result'] != null) {
          btnController.success();
          await Future.delayed(Duration(seconds: 1));
          appSnackBar("success", "title_msg_succes".tr,
              "Documents soumis avec succès, en attente de validation".tr);
          Get.toNamed(AppRoutes.becomeZemExamenScreen);
          print('Documents mis à jour');
        } else {
          btnController.error();
          await Future.delayed(Duration(seconds: 1));
          btnController.reset();
          isSubmitting.value = false;
          appSnackBar(
              "error", "title_msg_oups".tr, "${'qqch_s\'est_mal_passe'.tr}");
        }
      } else {
        // Utiliser le POST pour créer un nouveau ZEM
        dynamic response =
            await apiClient.postWithFileFromApi(becomeZemUrl, formData);
        if (response['result'] != null) {
          btnController.success();
          await Future.delayed(Duration(seconds: 1));
          appSnackBar("success", "title_msg_succes".tr,
              "info_exam_en_cours_de_traitement".tr);
          Get.toNamed(AppRoutes.becomeZemExamenScreen);
          print('Formulaire soumis');
        } else {
          btnController.error();
          await Future.delayed(Duration(seconds: 1));
          btnController.reset();
          isSubmitting.value = false;
          appSnackBar(
              "error", "title_msg_oups".tr, "${'qqch_s\'est_mal_passe'.tr}");
        }
      }
    } catch (e) {
      btnController.error();
      await Future.delayed(Duration(seconds: 1));
      btnController.reset();
      isSubmitting.value = false;
      appSnackBar("error", "title_msg_oups".tr,
          "Problème de connexion. Veuillez réessayer.".tr);
    }
  }
}
