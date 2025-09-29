import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/image_constant.dart';
import 'package:zpickup_mobile/core/utils/responsive_layout.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/presentation/chat_screen/controller/chat_controller.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';
import 'package:zpickup_mobile/routes/app_routes.dart';
import 'package:zpickup_mobile/theme/app_decoration.dart';
import 'package:zpickup_mobile/widgets/custom_image_view.dart';

class CustomDrawer extends StatelessWidget {
  ProfilController controller = Get.put(ProfilController());
  ChatController chatController = Get.put(ChatController());
  final UserSessionServiceInjected userSessionService =
      Get.find<UserSessionServiceInjected>();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: ColorConstant.whiteA700,
      elevation: 0,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            height: ResponsiveLayout.isLandscape(context) ? size.height * 0.45 : size.height * 0.25,
            decoration: BoxDecoration(
                color: ColorConstant.indigo300,
                borderRadius:
                    const BorderRadius.only(bottomRight: Radius.circular(17))),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      height:  ResponsiveLayout.isLandscape(context) ? 95 : 90,
                      width:  ResponsiveLayout.isLandscape(context) ? 120 : 95,
                      padding:
                          controller.userProfil.value["user_profile_image"] !=
                                  null
                              ? getPadding(all: 0)
                              : getPadding(all: 7),
                      decoration: AppDecoration.fillIndigo300.copyWith(
                          borderRadius: BorderRadiusStyle.roundedBorder36),
                      child: Stack(
                        children: [
                          Obx(() {
                            return controller.userProfil
                                        .value["user_profile_image"] !=
                                    null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(36),
                                    child: Container(
                                      height:  ResponsiveLayout.isLandscape(context) ? getSize(95.00) : getSize(85),
                                      width: ResponsiveLayout.isLandscape(context) ? getSize(115.00) : getSize(85),
                                      child: CustomImageView(
                                        url:
                                            '$originUrl${controller.userProfil.value["user_profile_image"]}',
                                        fit: BoxFit.cover,
                                        height: double.infinity,
                                        width: double.infinity,
                                        alignment: Alignment.center,
                                      ),
                                    ),
                                  )
                                : controller.userProfil.value["zem"] != null
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(36),
                                        child: Container(
                                          height:  ResponsiveLayout.isLandscape(context) ? getSize(95.00) : getSize(85),
                                          width: ResponsiveLayout.isLandscape(context) ? getSize(115.00) : getSize(85),
                                          child: CustomImageView(
                                            url:
                                                '$originUrl${controller.userProfil.value["zem"]["zem_profile_image"]}',
                                            fit: BoxFit.cover,
                                            height: double.infinity,
                                            width: double.infinity,
                                            alignment: Alignment.center,
                                          ),
                                        ),
                                      )
                                    : ClipRRect(
                                        borderRadius: BorderRadius.circular(36),
                                        child: Container(
                                          height:  ResponsiveLayout.isLandscape(context) ? getSize(95.00) : getSize(85),
                                          width: ResponsiveLayout.isLandscape(context) ? getSize(115.00) : getSize(85),
                                          child: CustomImageView(
                                            imagePath: ImageConstant.imgProfil3,
                                            fit: BoxFit.cover,
                                            height: double.infinity,
                                            width: double.infinity,
                                            alignment: Alignment.center,
                                          ),
                                        ),
                                      );
                          })
                        ],
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 8,
                ),
                Obx(() => Text(
                    "${controller.userProfil.value["firstname"] ?? ''} ${controller.userProfil.value["lastname"] ?? ''}",
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.left,
                    style: TextStyle(
                        color: ColorConstant.whiteA700,
                        fontSize: 14,
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w500))),
                Container(
                  decoration: BoxDecoration(
                    color: ColorConstant.whiteA700.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                    child: Obx(
                      () => Text(
                        "${controller.userProfil.value["phone_number"] ?? ''}",
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            color: ColorConstant.whiteA700,
                            fontSize: 14,
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 8,
                ),
                Obx(() {
                  if (controller.userProfil.value["zem"] != null &&
                      controller.userProfil.value["zem"]["is_ambassador"] ==
                          true) {
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: ColorConstant.indigo300,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Colors.white,
                          width: 1.5,
                        ),
                      ),
                      child: Text(
                        "Ambassador",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  } else {
                    return SizedBox();
                  }
                }),
              ],
            ),
          ),
          ListTile(
            leading:
                Icon(Icons.person_2_outlined, color: ColorConstant.indigo300),
            title: Text("lbl_profil".tr),
            onTap: () {
              Get.toNamed(AppRoutes.infosScreen);
            },
          ),
          ListTile(
            leading: Icon(Icons.monetization_on_outlined,
                color: ColorConstant.indigo300),
            title: Text("lbl_gains".tr),
            onTap: () {
              Get.toNamed(AppRoutes.walletScreen);
            },
          ),
          userSessionService.user["user_type"] == "zem"
              ? userSessionService.user["zem"]["profile_validation_status"] ==
                      "validated"
                  ? ListTile(
                      leading: Icon(Icons.watch_later_outlined,
                          color: ColorConstant.indigo300),
                      title: Text("lbl_compteur".tr),
                      onTap: () {
                        Get.toNamed(AppRoutes.counterPage);
                      },
                    )
                  : SizedBox()
              : SizedBox(),
          ListTile(
            leading: Icon(Icons.share, color: ColorConstant.indigo300),
            title: Text("lbl_partager".tr),
            onTap: () {
              Get.toNamed(AppRoutes.shareScreen);
            },
          ),
          ListTile(
            leading: Icon(Icons.chat_outlined, color: ColorConstant.indigo300),
            title: Text("Live Chat"),
            onTap: () async {
              await chatController.getDiscussionList();
              Get.toNamed(AppRoutes.chatScreen);
            },
          ),
          ListTile(
            leading:
                Icon(Icons.list_alt_rounded, color: ColorConstant.indigo300),
            title: Text("FAQ".tr),
            onTap: () {
              Get.toNamed(AppRoutes.faqScreen);
            },
          ),
          ExpansionTile(
            leading: Icon(Icons.more_horiz_sharp, color: ColorConstant.indigo300),
            title: Text("lbl_a_propos".tr),
            iconColor: ColorConstant.indigo300,
            collapsedIconColor: ColorConstant.indigo300,
            children: [
              ListTile(
                leading: Icon(Icons.privacy_tip_outlined,
                    color: ColorConstant.indigo300),
                title: Text("lbl_politique_de_confidentialite".tr),
                onTap: () {
                  Get.toNamed(AppRoutes.privacyPolicyScreen);
                },
              ),
              ListTile(
                leading: Icon(Icons.copyright_outlined,
                    color: ColorConstant.indigo300),
                title: Text("lbl_terms_conditions".tr),
                onTap: () {
                  Get.toNamed(AppRoutes.termsConditionsScreen);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
