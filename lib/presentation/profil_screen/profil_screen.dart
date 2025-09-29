import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:zpickup_mobile/core/utils/responsive_layout.dart';
import 'package:zpickup_mobile/presentation/delete_account_bottomsheet/mobile/delete_account_bottomsheet_screen_mobile.dart';
import 'package:zpickup_mobile/presentation/delete_account_bottomsheet/tablet/delete_account_bottomsheet_screen_tablet.dart';
import 'package:zpickup_mobile/presentation/sign_out_bottomsheet/mobile/sign_out_bottomsheet_screen_mobile.dart';
import 'package:zpickup_mobile/presentation/sign_out_bottomsheet/tablet/sign_out_bottomsheet_screen_tablet.dart';
import 'package:zpickup_mobile/presentation/zems/devenir_zem_acceuil_screen/controller/devenir_zem_accueil_controller.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';
import 'controller/profil_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/custom_icon_button.dart';

class ProfilScreen extends StatelessWidget {
  ProfilController controller = Get.put(ProfilController());
  BecomeZemWelcomeController becomeZemController =
      Get.put(BecomeZemWelcomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        title: AppbarTitle(
          text: "lbl_profil".tr,
        ),
        backgroundColor: ColorConstant.indigo30019,
        elevation: 0,
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.loading.value) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        return Container(
          width: size.width,
          child: Stack(
            children: [
              Container(
                width: size.width,
                height: size.height,
                color: ColorConstant.indigo30019,
              ),
              Container(
                padding: getPadding(left: 29, top: 31, right: 29, bottom: 31),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: ResponsiveLayout.isLandscape(context)
                            ? getVerticalSize(110)
                            : getVerticalSize(82.00),
                        width: ResponsiveLayout.isLandscape(context)
                            ? getHorizontalSize(35)
                            : getHorizontalSize(73.00),
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            Align(
                              alignment: Alignment.topCenter,
                              child: Card(
                                clipBehavior: Clip.antiAlias,
                                elevation: 0,
                                margin: EdgeInsets.all(0),
                                color: ColorConstant.indigo300,
                                shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadiusStyle.roundedBorder36),
                                child: Obx(() {
                                  if (controller.isUploadingImage.value) {
                                    return Container(
                                      height: getSize(75.00),
                                      width: getSize(75.00),
                                      decoration: BoxDecoration(
                                        color: ColorConstant.indigo300,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                        ),
                                      ),
                                    );
                                  }

                                  return controller.userProfil
                                              .value["user_profile_image"] !=
                                          null
                                      ? ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(36),
                                          child: Container(
                                            height:
                                                ResponsiveLayout.isLandscape(
                                                        context)
                                                    ? getSize(100.00)
                                                    : getSize(85),
                                            width: ResponsiveLayout.isLandscape(
                                                    context)
                                                ? getSize(100.00)
                                                : getSize(85),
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
                                      : controller.userProfil.value["zem"] !=
                                              null
                                          ? ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(36),
                                              child: Container(
                                                height: ResponsiveLayout
                                                        .isLandscape(context)
                                                    ? getSize(100.00)
                                                    : getSize(85),
                                                width: ResponsiveLayout
                                                        .isLandscape(context)
                                                    ? getSize(100.00)
                                                    : getSize(85),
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
                                              borderRadius:
                                                  BorderRadius.circular(36),
                                              child: Container(
                                                height: ResponsiveLayout
                                                        .isLandscape(context)
                                                    ? getSize(100.00)
                                                    : getSize(85),
                                                width: ResponsiveLayout
                                                        .isLandscape(context)
                                                    ? getSize(100.00)
                                                    : getSize(85),
                                                child: CustomImageView(
                                                  imagePath:
                                                      ImageConstant.imgProfil3,
                                                  fit: BoxFit.cover,
                                                  height: double.infinity,
                                                  width: double.infinity,
                                                  alignment: Alignment.center,
                                                ),
                                              ),
                                            );
                                }),
                              ),
                            ),
                            CustomIconButton(
                                height: ResponsiveLayout.isLandscape(context)
                                    ? 50
                                    : 31,
                                width: ResponsiveLayout.isLandscape(context)
                                    ? 50
                                    : 31,
                                margin: ResponsiveLayout.isLandscape(context)
                                    ? getMargin(right: 1, bottom: 1)
                                    : getMargin(top: 50, left: 40),
                                variant: IconButtonVariant.OutlineGray100,
                                shape: IconButtonShape.RoundedBorder15,
                                padding: IconButtonPadding.PaddingAll9,
                                alignment: Alignment.bottomRight,
                                onTap: () {
                                  onTapBtnCamera(context);
                                },
                                child: CustomImageView(
                                    svgPath: ImageConstant.imgCamera))
                          ],
                        ),
                      ),
                      Padding(
                          padding: ResponsiveLayout.isLandscape(context)
                              ? getPadding(top: 10)
                              : getPadding(top: 1),
                          child: Obx(() => Text(
                              "${controller.userProfil.value["firstname"] ?? ''} ${controller.userProfil.value["lastname"] ?? ''}",
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.left,
                              style: AppStyle.txtPoppinsSemiBold16Black900
                                  .copyWith(
                                      fontSize: 22,
                                      height: getVerticalSize(1.00))))),
                      SizedBox(
                        height: 8,
                      ),

                      // Badge Ambassador
                      Obx(() {
                        if (controller.userProfil.value["zem"] != null &&
                            controller.userProfil.value["zem"]
                                    ["is_ambassador"] ==
                                true) {
                          return Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: ColorConstant.indigo300,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Colors.white,
                                width: 1.5,
                              ),
                            ),
                            child: Text(
                              'lbl_ambassador'.tr,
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

                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              InkWell(
                                child: Padding(
                                    padding: getPadding(
                                        left: 10,
                                        top: 20,
                                        bottom: 20,
                                        right: 11),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          CustomImageView(
                                            svgPath: ImageConstant.imgUser,
                                            height: getVerticalSize(25.00),
                                            width: getHorizontalSize(22.00),
                                          ),
                                          Padding(
                                              padding: getPadding(
                                                  left: 15, top: 1, bottom: 1),
                                              child: Text(
                                                  "msg_mes_informations".tr,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.left,
                                                  style: AppStyle
                                                      .txtPoppinsMedium14Black900
                                                      .copyWith(
                                                          fontSize: 17,
                                                          height:
                                                              getVerticalSize(
                                                                  1.00)))),
                                          Spacer(),
                                          CustomImageView(
                                              svgPath:
                                                  ImageConstant.imgArrowright,
                                              height: getVerticalSize(14.00),
                                              width: getHorizontalSize(7.00),
                                              margin:
                                                  getMargin(top: 5, bottom: 5))
                                        ])),
                                onTap: () async {
                                  final result =
                                      await Get.toNamed(AppRoutes.infosScreen);
                                  if (result == true) {
                                    // Recharge les données du profil
                                    controller.getUserConnectedUserInfo();
                                  }
                                },
                              ),
                              if (controller.userProfil.value['zem'] != null &&
                                  controller.userProfil.value['zem']
                                          ['profile_validation_status'] ==
                                      'validated')
                                Column(
                                  children: [
                                    Container(
                                        height: getVerticalSize(1.00),
                                        width: getHorizontalSize(332.00),
                                        decoration: BoxDecoration(
                                            color: ColorConstant.indigo3004c)),
                                    InkWell(
                                      child: Padding(
                                          padding: getPadding(
                                              left: 10,
                                              top: 20,
                                              bottom: 20,
                                              right: 11),
                                          child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                CustomImageView(
                                                  color: ColorConstant.gray500,
                                                  svgPath: ImageConstant
                                                      .imgCounterZem,
                                                  height:
                                                      getVerticalSize(25.00),
                                                  width:
                                                      getHorizontalSize(22.00),
                                                ),
                                                Padding(
                                                    padding: getPadding(
                                                        left: 15,
                                                        top: 1,
                                                        bottom: 1),
                                                    child: Text(
                                                        "lbl_compteur".tr,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.left,
                                                        style: AppStyle
                                                            .txtPoppinsMedium14Black900
                                                            .copyWith(
                                                                fontSize: 17,
                                                                height:
                                                                    getVerticalSize(
                                                                        1.00)))),
                                                Spacer(),
                                                CustomImageView(
                                                    svgPath: ImageConstant
                                                        .imgArrowright,
                                                    height:
                                                        getVerticalSize(14.00),
                                                    width:
                                                        getHorizontalSize(7.00),
                                                    margin: getMargin(
                                                        top: 5, bottom: 5))
                                              ])),
                                      onTap: () {
                                        Get.toNamed(AppRoutes.counterPage);
                                      },
                                    ),
                                  ],
                                ),
                              Container(
                                  height: getVerticalSize(1.00),
                                  width: getHorizontalSize(332.00),
                                  decoration: BoxDecoration(
                                      color: ColorConstant.indigo3004c)),
                              InkWell(
                                child: Padding(
                                    padding: getPadding(
                                        left: 10,
                                        top: 20,
                                        bottom: 20,
                                        right: 11),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          CustomImageView(
                                            svgPath: ImageConstant.imgWallet,
                                            height: getVerticalSize(25.00),
                                            width: getHorizontalSize(22.00),
                                          ),
                                          Padding(
                                              padding: getPadding(left: 16),
                                              child: Text(
                                                  "msg_mon_portefeuille".tr,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.left,
                                                  style: AppStyle
                                                      .txtPoppinsMedium14Black900
                                                      .copyWith(
                                                          fontSize: 17,
                                                          height:
                                                              getVerticalSize(
                                                                  1.00)))),
                                          Spacer(),
                                          CustomImageView(
                                              svgPath:
                                                  ImageConstant.imgArrowright,
                                              height: getVerticalSize(14.00),
                                              width: getHorizontalSize(7.00),
                                              margin:
                                                  getMargin(top: 4, bottom: 4))
                                        ])),
                                onTap: () {
                                  Get.toNamed(AppRoutes.walletScreen);
                                },
                              ),
                              Container(
                                  height: getVerticalSize(1.00),
                                  width: getHorizontalSize(332.00),
                                  decoration: BoxDecoration(
                                      color: ColorConstant.indigo3004c)),
                              Obx(() {
                                if (controller.userProfil.value["zem"] !=
                                        null &&
                                    controller.userProfil.value["zem"]
                                            ["is_ambassador"] ==
                                        true) {
                                  return Column(
                                    children: [
                                      InkWell(
                                        child: Padding(
                                            padding: getPadding(
                                                left: 10,
                                                top: 20,
                                                bottom: 20,
                                                right: 11),
                                            child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  CustomImageView(
                                                    svgPath:
                                                        ImageConstant.imgWallet,
                                                    height:
                                                        getVerticalSize(25.00),
                                                    width: getHorizontalSize(
                                                        22.00),
                                                  ),
                                                  Padding(
                                                      padding:
                                                          getPadding(left: 16),
                                                      child: Text(
                                                          "msg_mon_portefeuille_abs"
                                                              .tr,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          textAlign:
                                                              TextAlign.left,
                                                          style: AppStyle
                                                              .txtPoppinsMedium14Black900
                                                              .copyWith(
                                                                  fontSize: 17,
                                                                  height:
                                                                      getVerticalSize(
                                                                          1.00)))),
                                                  Spacer(),
                                                  CustomImageView(
                                                      svgPath: ImageConstant
                                                          .imgArrowright,
                                                      height: getVerticalSize(
                                                          14.00),
                                                      width: getHorizontalSize(
                                                          7.00),
                                                      margin: getMargin(
                                                          top: 4, bottom: 4))
                                                ])),
                                        onTap: () {
                                          Get.toNamed(
                                              AppRoutes.absWalletScreen);
                                        },
                                      ),
                                      Container(
                                          height: getVerticalSize(1.00),
                                          width: getHorizontalSize(332.00),
                                          decoration: BoxDecoration(
                                              color:
                                                  ColorConstant.indigo3004c)),
                                    ],
                                  );
                                } else {
                                  return SizedBox();
                                }
                              }),
                              InkWell(
                                child: Padding(
                                    padding: getPadding(
                                        left: 10,
                                        top: 20,
                                        bottom: 20,
                                        right: 11),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          CustomImageView(
                                            svgPath: ImageConstant.imgInfo,
                                            height: getVerticalSize(25.00),
                                            width: getHorizontalSize(22.00),
                                          ),
                                          Padding(
                                              padding: getPadding(left: 16),
                                              child: Text(
                                                  "lbl_mon_historique".tr,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.left,
                                                  style: AppStyle
                                                      .txtPoppinsMedium14Black900
                                                      .copyWith(
                                                          fontSize: 17,
                                                          height:
                                                              getVerticalSize(
                                                                  1.00)))),
                                          Spacer(),
                                          CustomImageView(
                                              svgPath:
                                                  ImageConstant.imgArrowright,
                                              height: getVerticalSize(14.00),
                                              width: getHorizontalSize(7.00),
                                              margin:
                                                  getMargin(top: 4, bottom: 4))
                                        ])),
                                onTap: () {
                                  if (controller
                                          .userProfil.value["user_type"] ==
                                      "customer") {
                                    Get.toNamed(AppRoutes.raceHistoryScreen);
                                  } else if (controller
                                          .userProfil.value["user_type"] ==
                                      "zem") {
                                    Get.toNamed(AppRoutes.zemRaceHistoryScreen);
                                  }
                                },
                              ),
                              Container(
                                height: getVerticalSize(1.00),
                                width: getHorizontalSize(332.00),
                                decoration: BoxDecoration(
                                    color: ColorConstant.indigo3004c),
                              ),
                              InkWell(
                                child: Padding(
                                    padding: getPadding(
                                        left: 10,
                                        top: 20,
                                        bottom: 20,
                                        right: 11),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Obx(() {
                                            return CustomImageView(
                                                svgPath: controller.userProfil
                                                            .value['zem'] ==
                                                        null
                                                    ? ImageConstant.imgMotorBike
                                                    : ImageConstant.imgZemDocs,
                                                color: ColorConstant.gray500,
                                                height: getVerticalSize(25.00),
                                                width: getHorizontalSize(22.00),
                                                margin: getMargin(
                                                    top: 3, bottom: 2));
                                          }),
                                          Padding(
                                              padding: getPadding(left: 18),
                                              child: Obx(() => Text(
                                                  controller.userProfil
                                                              .value['zem'] ==
                                                          null
                                                      ? "msg_devenir_zem".tr
                                                      : 'lbl_voir_documents'.tr,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.left,
                                                  style: AppStyle
                                                      .txtPoppinsMedium14Black900
                                                      .copyWith(
                                                          fontSize: 17,
                                                          height:
                                                              getVerticalSize(
                                                                  1.00))))),
                                          Spacer(),
                                          CustomImageView(
                                              svgPath:
                                                  ImageConstant.imgArrowright,
                                              height: getVerticalSize(14.00),
                                              width: getHorizontalSize(7.00),
                                              margin:
                                                  getMargin(top: 3, bottom: 3))
                                        ])),
                                onTap: () {
                                  if (controller.userProfil.value['zem'] !=
                                      null) {
                                    if (controller.userProfil.value['zem']
                                            ['is_temporal'] ==
                                        false) {
                                      if (controller.userProfil.value['zem']
                                              ['profile_validation_status'] ==
                                          'in_progress') {
                                        Get.toNamed(
                                            AppRoutes.becomeZemExamenScreen);
                                      } else if (controller
                                                  .userProfil.value['zem']
                                              ['profile_validation_status'] ==
                                          'validated') {
                                        Get.toNamed(
                                            AppRoutes.viewDocumentsScreen);
                                      }
                                    } else {
                                      showMaterialModalBottomSheet(
                                          context: context,
                                          builder: (context) => Container(
                                                padding: getPadding(
                                                  left: 29,
                                                  top: 27,
                                                  right: 29,
                                                  bottom: 27,
                                                ),
                                                decoration: AppDecoration
                                                    .fillGray100
                                                    .copyWith(
                                                  borderRadius:
                                                      BorderRadiusStyle
                                                          .roundedBorder10,
                                                ),
                                                height: size.height * 0.32,
                                                child: Column(
                                                  children: [
                                                    Text('lbl_warning'.tr,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: AppStyle
                                                            .txtPoppinsBold14Red400
                                                            .copyWith(
                                                                height:
                                                                    getVerticalSize(
                                                                        1.00))),
                                                    SizedBox(
                                                      height: 20,
                                                    ),
                                                    Text(
                                                      'msg_doc_update_question'
                                                          .tr,
                                                      overflow:
                                                          TextOverflow.clip,
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: AppStyle
                                                          .txtPoppinsRegular30
                                                          .copyWith(
                                                              height:
                                                                  getVerticalSize(
                                                                      1.00)),
                                                    ),
                                                    Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal:
                                                                    8.0),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceEvenly,
                                                          children: [
                                                            CustomButton(
                                                              height: 54,
                                                              width:
                                                                  size.width *
                                                                      0.35,
                                                              text: "no".tr,
                                                              margin: getMargin(
                                                                top: 26,
                                                                bottom: 5,
                                                              ),
                                                              variant: ButtonVariant
                                                                  .OutlineBlueGrey800,
                                                              fontStyle:
                                                                  ButtonFontStyle
                                                                      .PoppinsBold16White,
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              onTap: () {
                                                                Navigator.pop(
                                                                    context);
                                                              },
                                                            ),
                                                            CustomButton(
                                                              height: 54,
                                                              width:
                                                                  size.width *
                                                                      0.35,
                                                              text: "yes".tr,
                                                              margin: getMargin(
                                                                top: 26,
                                                                bottom: 5,
                                                              ),
                                                              variant: ButtonVariant
                                                                  .OutlineIndigo300,
                                                              fontStyle:
                                                                  ButtonFontStyle
                                                                      .PoppinsBold16Indigo300,
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              onTap: () {
                                                                Get.toNamed(
                                                                    AppRoutes
                                                                        .becomeZemScreen,
                                                                    arguments: [
                                                                      becomeZemController
                                                                          .type_account
                                                                          .value
                                                                    ]);
                                                              },
                                                            )
                                                          ],
                                                        ))
                                                  ],
                                                ),
                                              ));
                                    }
                                  } else {
                                    Get.toNamed(
                                        AppRoutes.becomeZemWelcomeScreen);
                                  }
                                },
                              ),
                              Container(
                                height: getVerticalSize(1.00),
                                width: getHorizontalSize(332.00),
                                decoration: BoxDecoration(
                                    color: ColorConstant.indigo3004c),
                              ),
                              InkWell(
                                child: Padding(
                                    padding: getPadding(
                                        left: 10,
                                        top: 20,
                                        bottom: 20,
                                        right: 11),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          CustomImageView(
                                              svgPath: ImageConstant.imgTrash,
                                              color: ColorConstant.red400,
                                              height: getVerticalSize(25.00),
                                              width: getHorizontalSize(22.00),
                                              margin:
                                                  getMargin(top: 3, bottom: 2)),
                                          Padding(
                                              padding: getPadding(left: 18),
                                              child: Text(
                                                  "lbl_supprimer_compte".tr,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.left,
                                                  style: AppStyle
                                                      .txtPoppinsRegular16Red400
                                                      .copyWith(
                                                          fontSize: 17,
                                                          height:
                                                              getVerticalSize(
                                                                  1.00)))),
                                          Spacer(),
                                          CustomImageView(
                                              svgPath:
                                                  ImageConstant.imgArrowright,
                                              height: getVerticalSize(14.00),
                                              width: getHorizontalSize(7.00),
                                              margin:
                                                  getMargin(top: 3, bottom: 3))
                                        ])),
                                onTap: () {
                                  showMaterialModalBottomSheet(
                                      context: context,
                                      builder: (context) => ResponsiveLayout(
                                            mobile:
                                                DeleteAccountBottomSheetScreenForMobile(),
                                            tablet:
                                                DeleteAccountBottomSheetScreenForTablet(),
                                          ));
                                },
                              ),
                              Container(
                                  height: getVerticalSize(1.00),
                                  width: getHorizontalSize(332.00),
                                  decoration: BoxDecoration(
                                      color: ColorConstant.indigo3004c)),
                              SizedBox(
                                height: 20,
                              ),
                              Padding(
                                  padding: getPadding(bottom: 1),
                                  child: TextButton(
                                    child: Text("lbl_d_connexion".tr,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.left,
                                        style: AppStyle.txtPoppinsBold14Red400
                                            .copyWith(
                                                height: getVerticalSize(1.00),
                                                fontSize: 18)),
                                    onPressed: () {
                                      showMaterialModalBottomSheet(
                                          context: context,
                                          builder: (context) =>
                                              ResponsiveLayout(
                                                mobile:
                                                    SignOutBottomSheetScreenForMobile(),
                                                tablet:
                                                    SignOutBottomSheetScreenForTablet(),
                                              ));
                                    },
                                  ))
                            ],
                          ),
                        ),
                      ),
                    ]),
              ),
            ],
          ),
        );
      }),
    );
  }

  onTapBtnCamera(BuildContext context) async {
    await PermissionManager.askForPermission(Permission.camera);
    await PermissionManager.askForPermission(Permission.storage);

    await showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return SafeArea(
            child: Wrap(
              children: <Widget>[
                ListTile(
                  leading: Icon(Icons.photo_library),
                  title: Text('Galerie'),
                  onTap: () {
                    Navigator.of(context).pop();
                    controller.pickImageFromGallery();
                  },
                ),
                ListTile(
                  leading: Icon(Icons.photo_camera),
                  title: Text('Caméra'),
                  onTap: () {
                    Navigator.of(context).pop();
                    controller.pickImageFromCamera();
                  },
                ),
              ],
            ),
          );
        });
  }

  onTapArrowleft13() {
    Get.back();
  }
}
