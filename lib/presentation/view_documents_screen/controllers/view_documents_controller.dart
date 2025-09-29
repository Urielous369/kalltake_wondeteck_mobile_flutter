import 'package:get/get.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/presentation/view_documents_screen/model/view_documents_model.dart';

class ViewDocumentsController extends GetxController {
  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();

  final documents = <ViewDocumentsModel>[].obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    loadDocuments();
  }

  void loadDocuments() {
    if (userSessionServiceInjected.user['zem'] != null) {
      documents.value = [
        ViewDocumentsModel(
          title: userSessionServiceInjected.user['zem']['card_type'] ==
                  "identity_card"
              ? "Carte d'identité"
              : userSessionServiceInjected.user['zem']['card_type'] ==
                      "cip_card"
                  ? "Carte CIP"
                  : userSessionServiceInjected.user['zem']['card_type'] ==
                          "passport_card"
                      ? "Passport"
                      : "Type de carte inconnu",
          imagePath: userSessionServiceInjected.user['zem']['card_image'],
          type: 'card_image',
        ),
        ViewDocumentsModel(
            title: "Photo de profil (Zem)",
            imagePath: userSessionServiceInjected.user['zem']
                ['zem_profile_image'],
            type: 'zem_profile_image'),
        ViewDocumentsModel(
            title: "Certificat de résidence",
            imagePath: userSessionServiceInjected.user['zem']
                ['image_of_residence_certificate'],
            type: 'image_of_residence_certificate'),
        ViewDocumentsModel(
            title: "Numéro IFU",
            imagePath: userSessionServiceInjected.user['zem']
                ['ifu_number_image'],
            type: 'ifu_number_image'),
        ViewDocumentsModel(
            title: "Photo de la plaque d'immatriculation",
            imagePath: userSessionServiceInjected.user['zem']['plate_picture'],
            type: 'plate_picture'),
      ];
    }
  }

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }
}
