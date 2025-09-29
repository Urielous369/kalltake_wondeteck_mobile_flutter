import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/utils/responsive_layout.dart';
import 'package:zpickup_mobile/presentation/infos_screen/widgets/change_pin_code_bottomsheet.dart';
import 'package:zpickup_mobile/presentation/infos_screen/widgets/forgot_password_bottom_sheet.dart';

import 'controller/infos_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/custom_icon_button.dart';
import 'package:zpickup_mobile/widgets/custom_text_form_field.dart';

// ignore_for_file: must_be_immutable
class InfosScreen extends GetWidget<InfosController> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        title: AppbarTitle(text: "lbl_profil".tr),
        backgroundColor: ColorConstant.indigo30019,
        elevation: 0,
        centerTitle: true,
        leading: AppbarImage(
            height: getVerticalSize(12.00),
            width: getHorizontalSize(18.00),
            svgPath: ImageConstant.imgArrowleft,
            margin: getMargin(left: 29, top: 22, bottom: 21),
            onTap: onTapArrowleft14),
        leadingWidth: 47,
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        child: SingleChildScrollView(
          child: Obx(
            () {
              if (controller.loading.value) {
                return Container(
                  height: MediaQuery.of(context).size.height -
                      AppBar().preferredSize.height,
                  color: ColorConstant.indigo30019,
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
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
                    Form(
                      key: _formKey,
                      child: Container(
                        width: size.width,
                        padding: getPadding(
                            left: 29, top: 31, right: 29, bottom: 31),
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
                                              borderRadius: BorderRadiusStyle
                                                  .roundedBorder36),
                                          child: Obx(() {
                                            if (controller
                                                .isUploadingImage.value) {
                                              return Container(
                                                height: getSize(75.00),
                                                width: getSize(75.00),
                                                decoration: BoxDecoration(
                                                  color:
                                                      ColorConstant.indigo300,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Center(
                                                  child:
                                                      CircularProgressIndicator(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              );
                                            }

                                            return controller.user.value[
                                                        "user_profile_image"] !=
                                                    null
                                                ? ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            36),
                                                    child: Container(
                                                      height: ResponsiveLayout
                                                              .isLandscape(
                                                                  context)
                                                          ? getSize(100.00)
                                                          : getSize(85),
                                                      width: ResponsiveLayout
                                                              .isLandscape(
                                                                  context)
                                                          ? getSize(100.00)
                                                          : getSize(85),
                                                      child: CustomImageView(
                                                        url:
                                                            '$originUrl${controller.user.value["user_profile_image"]}',
                                                        fit: BoxFit.cover,
                                                        height: double.infinity,
                                                        width: double.infinity,
                                                        alignment:
                                                            Alignment.center,
                                                      ),
                                                    ),
                                                  )
                                                : controller.user
                                                            .value["zem"] !=
                                                        null
                                                    ? ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(36),
                                                        child: Container(
                                                          height: ResponsiveLayout
                                                                  .isLandscape(
                                                                      context)
                                                              ? getSize(100.00)
                                                              : getSize(85),
                                                          width: ResponsiveLayout
                                                                  .isLandscape(
                                                                      context)
                                                              ? getSize(100.00)
                                                              : getSize(85),
                                                          child:
                                                              CustomImageView(
                                                            url:
                                                                '$originUrl${controller.user.value["zem"]["zem_profile_image"]}',
                                                            fit: BoxFit.cover,
                                                            height:
                                                                double.infinity,
                                                            width:
                                                                double.infinity,
                                                            alignment: Alignment
                                                                .center,
                                                          ),
                                                        ),
                                                      )
                                                    : ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(36),
                                                        child: Container(
                                                          height: ResponsiveLayout
                                                                  .isLandscape(
                                                                      context)
                                                              ? getSize(100.00)
                                                              : getSize(85),
                                                          width: ResponsiveLayout
                                                                  .isLandscape(
                                                                      context)
                                                              ? getSize(100.00)
                                                              : getSize(85),
                                                          child:
                                                              CustomImageView(
                                                            imagePath:
                                                                ImageConstant
                                                                    .imgProfil3,
                                                            fit: BoxFit.cover,
                                                            height:
                                                                double.infinity,
                                                            width:
                                                                double.infinity,
                                                            alignment: Alignment
                                                                .center,
                                                          ),
                                                        ),
                                                      );
                                          }),
                                        ),
                                      ),
                                      CustomIconButton(
                                          height: ResponsiveLayout.isLandscape(
                                                  context)
                                              ? 50
                                              : 31,
                                          width: ResponsiveLayout.isLandscape(
                                                  context)
                                              ? 50
                                              : 31,
                                          margin: ResponsiveLayout.isLandscape(
                                                  context)
                                              ? getMargin(right: 1, bottom: 1)
                                              : getMargin(top: 50, left: 40),
                                          variant:
                                              IconButtonVariant.OutlineGray100,
                                          shape:
                                              IconButtonShape.RoundedBorder15,
                                          padding:
                                              IconButtonPadding.PaddingAll9,
                                          alignment: Alignment.bottomRight,
                                          onTap: () {
                                            onTapBtnCamera(context);
                                          },
                                          child: CustomImageView(
                                              svgPath: ImageConstant.imgCamera))
                                    ])),
                            Padding(
                                padding: ResponsiveLayout.isLandscape(context)
                                    ? getPadding(top: 10)
                                    : getPadding(top: 1),
                                child: Obx(() => Text(
                                    "${controller.user.value["firstname"] ?? ''} ${controller.user.value["lastname"] ?? ''}",
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.left,
                                    style: AppStyle.txtPoppinsSemiBold16Black900
                                        .copyWith(
                                            height: getVerticalSize(1.00))))),
                            SizedBox(
                              height: 8,
                            ),
                            Obx(() {
                              if (controller.user.value["zem"] != null &&
                                  controller.user.value["zem"]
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
                            Padding(
                                padding: getPadding(top: 53),
                                child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomImageView(
                                          svgPath: ImageConstant.imgUser,
                                          height: getSize(24.00),
                                          width: getSize(24.00),
                                          margin: getMargin(bottom: 16)),
                                      CustomTextFormField(
                                        readOnly: true,
                                        width: 295,
                                        focusNode: FocusNode(),
                                        controller:
                                            controller.group121Controller,
                                        hintText: "lbl_pr_nom".tr,
                                        margin: getMargin(top: 4),
                                        variant: TextFormFieldVariant.None,
                                      )
                                    ])),
                            Container(
                                height: getVerticalSize(1.00),
                                width: getHorizontalSize(332.00),
                                decoration: BoxDecoration(
                                    color: ColorConstant.indigo3004c)),
                            Padding(
                                padding: getPadding(top: 20),
                                child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomImageView(
                                          svgPath: ImageConstant.imgUser,
                                          height: getSize(24.00),
                                          width: getSize(24.00),
                                          margin: getMargin(bottom: 16)),
                                      CustomTextFormField(
                                        readOnly: true,
                                        width: 295,
                                        focusNode: FocusNode(),
                                        controller:
                                            controller.group122Controller,
                                        hintText: "lbl_nom".tr,
                                        margin: getMargin(top: 4),
                                        variant: TextFormFieldVariant.None,
                                      )
                                    ])),
                            Container(
                                height: getVerticalSize(1.00),
                                width: getHorizontalSize(332.00),
                                decoration: BoxDecoration(
                                    color: ColorConstant.indigo3004c)),
                            Padding(
                                padding: getPadding(top: 20),
                                child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomImageView(
                                          color: ColorConstant.gray500,
                                          svgPath: ImageConstant.imgPhone,
                                          height: getSize(22.00),
                                          width: getSize(22.00),
                                          margin: getMargin(bottom: 16)),
                                      CustomTextFormField(
                                        readOnly: true,
                                        width: 295,
                                        focusNode: FocusNode(),
                                        controller: controller.phoneController,
                                        hintText: "lbl_t_l_phone".tr,
                                        margin: getMargin(top: 4),
                                        variant: TextFormFieldVariant.None,
                                      )
                                    ])),
                            Container(
                                height: getVerticalSize(1.00),
                                width: getHorizontalSize(332.00),
                                decoration: BoxDecoration(
                                    color: ColorConstant.indigo3004c)),
                            controller.user.value["email_address"] != null
                                ? Padding(
                                    padding: getPadding(top: 20),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CustomImageView(
                                              color: ColorConstant.gray500,
                                              svgPath: ImageConstant.imgMail,
                                              height: getSize(22.00),
                                              width: getSize(22.00),
                                              margin: getMargin(bottom: 16)),
                                          CustomTextFormField(
                                            readOnly: true,
                                            width: 295,
                                            focusNode: FocusNode(),
                                            controller:
                                                controller.emailController,
                                            hintText: "lbl_email".tr,
                                            margin: getMargin(top: 4),
                                            variant: TextFormFieldVariant.None,
                                          ),
                                          Container(
                                              height: getVerticalSize(1.00),
                                              width: getHorizontalSize(332.00),
                                              decoration: BoxDecoration(
                                                  color: ColorConstant.indigo3004c)),
                                        ]))
                                : SizedBox(),
                            InkWell(
                              child: Padding(
                                  padding: getPadding(
                                      top: 20, bottom: 20, right: 11),
                                  child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        CustomImageView(
                                            svgPath: ImageConstant.imgLock,
                                            color: ColorConstant.indigo300,
                                            height: getVerticalSize(25.00),
                                            width: getHorizontalSize(22.00),
                                            margin:
                                                getMargin(top: 3, bottom: 2)),
                                        Padding(
                                            padding: getPadding(left: 18),
                                            child: Text(
                                                "Réinitialiser le mot de passe",
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.left,
                                                style: AppStyle
                                                    .txtPoppinsRegular16Indigo300
                                                    .copyWith(
                                                        fontSize: 17,
                                                        height: getVerticalSize(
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
                                  enableDrag: true,
                                  isDismissible: true,
                                  bounce: true,
                                  builder: (context) => SingleChildScrollView(
                                    controller:
                                        ModalScrollController.of(context),
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        bottom: MediaQuery.of(context)
                                            .viewInsets
                                            .bottom,
                                      ),
                                      child: ForgotPasswordBottomSheet(),
                                    ),
                                  ),
                                );
                              },
                            ),
                            Container(
                                height: getVerticalSize(1.00),
                                width: getHorizontalSize(332.00),
                                decoration: BoxDecoration(
                                    color: ColorConstant.indigo3004c)),
                            InkWell(
                              child: Padding(
                                  padding: getPadding(
                                      top: 20, bottom: 20, right: 11),
                                  child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        CustomImageView(
                                            svgPath: ImageConstant.imgPinCode,
                                            color: ColorConstant.indigo300,
                                            height: getVerticalSize(25.00),
                                            width: getHorizontalSize(22.00),
                                            margin:
                                                getMargin(top: 3, bottom: 2)),
                                        Padding(
                                            padding: getPadding(left: 18),
                                            child: Text(
                                                "Réinitialiser mon code pin",
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.left,
                                                style: AppStyle
                                                    .txtPoppinsRegular16Indigo300
                                                    .copyWith(
                                                        fontSize: 17,
                                                        height: getVerticalSize(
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
                                  enableDrag: true,
                                  isDismissible: true,
                                  bounce: true,
                                  builder: (context) => SingleChildScrollView(
                                    controller:
                                        ModalScrollController.of(context),
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        bottom: MediaQuery.of(context)
                                            .viewInsets
                                            .bottom,
                                      ),
                                      child: ChangePinCodeBottomsheet(),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ),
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

  onTapArrowleft14() {
    Get.back(result: true);
  }
}
