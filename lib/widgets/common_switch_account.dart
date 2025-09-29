import 'package:flutter/material.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/widgets/switch_account_bottom_sheet.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/widgets/verif_status_bottom_sheet.dart';


class CommonSwitchAccount extends StatefulWidget {
  CommonSwitchAccount();

  @override
  State<CommonSwitchAccount> createState() => _CommonSwitchAccountState();
}

class _CommonSwitchAccountState extends State<CommonSwitchAccount> {
  UserSessionServiceInjected userSessionServiceInjected = Get.find<UserSessionServiceInjected>();

  final apiClient = ApiClient();

  @override
  Widget build(BuildContext context) {
    return _buildImageView();
  }

  Widget _buildImageView() {
    String userType = userSessionServiceInjected.user['user_type'];

    return  Positioned(
      right: 10,
      top: size.height / 2,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 5,
            )
          ],
          borderRadius: BorderRadius.circular(8),
        ),
        child: ToggleButtons(
          direction: Axis.vertical,
          isSelected: [
            userType == 'customer',
            userType == 'zem',
          ],
          onPressed: (int index) {
            if (index == 0 || index == 1) {
              switchAccount(index);
            }
          },
          borderRadius: BorderRadius.circular(8),
          selectedColor: Colors.white,
          fillColor: ColorConstant.indigo300,
          color: ColorConstant.indigo300,
          renderBorder: true,
          constraints: const BoxConstraints(
            minHeight: 48,
            minWidth: 48,
          ),
          children: [
            Container(
              constraints: const BoxConstraints(
                minHeight: 48,
                minWidth: 48,
              ),
              child: Icon(
                Icons.person,
                color: userType == 'customer' ? Colors.white : null,
              ),
            ),
            Container(
              constraints: const BoxConstraints(
                minHeight: 48,
                minWidth: 48,
              ),
              child: Icon(
                Icons.motorcycle,
                color: userType == 'zem' ? Colors.white : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void switchAccount(int index) async {
    final user = userSessionServiceInjected.user;

    if(user!=null){
      switch(index){

        case 0:
          if(user["user_type"]=="zem"){
            Get.bottomSheet(
                Container(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(Get.context!).size.height * 0.8,
                  ),
                  child: CustomSwitchAccountBottomSheet(
                      title: "lbl_switch_account".tr,
                      message: "log_switch_action_question".tr,
                      onConfirm: () async {
                        await updateUserType('customer');
                        Get.offNamedUntil(AppRoutes.splashScreen, (route) => false);
                      }),
                ),
                isScrollControlled: true, 
                enableDrag: true,
                useRootNavigator: true,
                isDismissible: true,
                ignoreSafeArea: false);
          }
          break;

        case 1:
          if(user["user_type"]=="customer"){
            if(user['zem'] != null){

              switch(user['zem']['profile_validation_status']){

                case 'in_progress':
                  Get.bottomSheet(
                      Container(
                        constraints: BoxConstraints(
                          maxHeight: MediaQuery.of(Get.context!).size.height * 0.8,
                        ),
                        child: VerifStatusBottomSheet(
                            title: "lbl_account_zem_unvalidated".tr,
                            message: "lbl_account_zem_unvalidated_msg".tr,
                            onConfirm: () async {
                              Get.back();
                            }),
                      ),
                      isScrollControlled: true, 
                      enableDrag: true,
                      useRootNavigator: true,
                      isDismissible: true,
                      ignoreSafeArea: false);
                  break;

                case 'rejected':
                  Get.bottomSheet(
                      Container(
                        constraints: BoxConstraints(
                          maxHeight: MediaQuery.of(Get.context!).size.height * 0.8,
                        ),
                        child: VerifStatusBottomSheet(
                            title: "lbl_account_zem_rejected".tr,
                            message: "lbl_account_zem_rejectd_msg".tr,
                            onConfirm: () async {
                              Get.back();
                            }),
                      ),
                      isScrollControlled: true, 
                      enableDrag: true,
                      useRootNavigator: true,
                      isDismissible: true,
                      ignoreSafeArea: false);
                  break;

                case 'validated':
                  Get.bottomSheet(
                      Container(
                        constraints: BoxConstraints(
                          maxHeight: MediaQuery.of(Get.context!).size.height * 0.8,
                        ),
                        child: CustomSwitchAccountBottomSheet(
                            title: "lbl_switch_account".tr,
                            message: "log_switch_action_question".tr,
                            onConfirm: () async {
                              // Mettre à jour le type d'utilisateur avant le splash screen
                              await updateUserType('zem');
                              Get.offNamedUntil(AppRoutes.splashScreen, (route) => false);
                            }),
                      ),
                      isScrollControlled: true, 
                      enableDrag: true,
                      useRootNavigator: true,
                      isDismissible: true,
                      ignoreSafeArea: false);
                  break;

                default:
                  Get.bottomSheet(
                      Container(
                        constraints: BoxConstraints(
                          maxHeight: MediaQuery.of(Get.context!).size.height * 0.8,
                        ),
                        child: VerifStatusBottomSheet(
                            title: "lbl_account_zem_unvalidated".tr,
                            message: "lbl_account_zem_unvalidated_msg".tr,
                            onConfirm: () async {
                              Get.back();
                            }),
                      ),
                      isScrollControlled: true, 
                      enableDrag: true,
                      useRootNavigator: true,
                      isDismissible: true,
                      ignoreSafeArea: false);
                  break;

              }
            }else{
              Get.bottomSheet(
                  Container(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(Get.context!).size.height * 0.8,
                    ),
                    child: CustomSwitchAccountBottomSheet(
                        title: "lbl_no_account_zem".tr,
                        message: "lbl_begin_zem".tr,
                        onConfirm: () {
                          Get.toNamed(AppRoutes.becomeZemWelcomeScreen);
                        }),
                  ),
                  isScrollControlled: true, 
                  enableDrag: true,
                  useRootNavigator: true,
                  isDismissible: true,
                  ignoreSafeArea: false);
            }
          }
          break;
      }
    }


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
