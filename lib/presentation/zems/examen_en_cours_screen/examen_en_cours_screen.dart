import 'package:flutter/material.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/zems/examen_en_cours_screen/controller/examen_en_cours_controller.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

class ExamenInProgressScreen extends GetWidget<ExamenInProgressController> {
  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();
  final apiClient = ApiClient();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorConstant.whiteA700,
        body: Container(
          width: size.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: size.width,
                padding: getPadding(
                  left: 58,
                  top: 32,
                  right: 58,
                  bottom: 32,
                ),
                decoration: AppDecoration.fillIndigo30019,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CustomImageView(
                      svgPath: ImageConstant.imgUndrawsecurityrea2rk,
                      height: getVerticalSize(
                        197.00,
                      ),
                      width: getHorizontalSize(
                        273.00,
                      ),
                      margin: getMargin(
                        top: 92,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Text(
                  "msg_exam_en_cours".tr,
                  maxLines: null,
                  textAlign: TextAlign.left,
                  style: AppStyle.txtPoppinsBold30.copyWith(
                    height: getVerticalSize(
                      1.00,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Text(
                  "msg_duree_exam".tr,
                  overflow: TextOverflow.clip,
                  textAlign: TextAlign.left,
                  style: AppStyle.txtPoppinsRegular16.copyWith(
                    height: getVerticalSize(
                      1.00,
                    ),
                  ),
                ),
              ),
              CustomButton(
                height: 54,
                width: 331,
                text: "btn_termine".tr,
                margin: getMargin(
                  top: 38,
                ),
                alignment: Alignment.center,
                onTap: () async {
                  await updateUserType('zem');
                  Get.offNamedUntil(AppRoutes.splashScreen, (route) => false);
                  //  Get.offAllNamed(AppRoutes.accueilZemScreen);
                  // Get.toNamed(AppRoutes.becomeZemScreen, arguments: [controller.type_account.value]);
                },
              ),
              SizedBox(
                height: getSize(20),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> updateUserType(String userType) async {
    final user_id = userSessionServiceInjected.user["_id"];

    String updateUserUrl = '$completeRegistrationUrl/' + user_id;

    try {
      Map<String, dynamic> payload = {"user_type": userType};

      var response = await apiClient.patchFromApi(updateUserUrl, payload);

      if (response['result'] != null) {
        await findAuthUser(); // Met à jour les informations de l'utilisateur
        appSnackBar("success", "Succès", "Vous venez de changer de compte");
      } else {
        appSnackBar("error", "Erreur", "Impossible de changer de compte");
      }
    } catch (e) {
      print("Erreur lors du changement de type d'utilisateur: $e");
      appSnackBar("error", "Erreur", "Une erreur est survenue");
    }
  }

  findAuthUser() async {
    final apiClient = ApiClient();

    var response = await apiClient.getFromApi(getConnectedUserUrl);

    if (response['result'] != null) {
      if (response["result"].containsKey("errors")) {
        appSnackBar(
            "error", "find_user_failed".tr, response["result"]["errors"][0]);
      } else {
        updateGlobalUserSessionInformation(response);
      }
    } else {
      Get.offNamedUntil(AppRoutes.welcomeScreen, (route) => false);
    }
  }

  updateGlobalUserSessionInformation(response) async {
    userSessionServiceInjected.user_exist.value = true;
    userSessionServiceInjected.user_token_exist.value = true;
    userSessionServiceInjected.user = response["result"];
  }
}
