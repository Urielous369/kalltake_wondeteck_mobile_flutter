import 'package:rounded_loading_button/rounded_loading_button.dart';

import 'controller/share_position_two_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';
import 'package:zpickup_mobile/widgets/custom_text_form_field.dart';

// ignore_for_file: must_be_immutable
class SharePositionTwoBottomsheet extends StatelessWidget {
  SharePositionTwoController controller = Get.put(SharePositionTwoController());

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        width: size.width,
        padding: getPadding(
          left: 29,
          top: 31,
          right: 29,
          bottom: 31,
        ),
        decoration: AppDecoration.fillGray100.copyWith(
          borderRadius: BorderRadiusStyle.roundedBorder10,
        ),
        child: Obx(() => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomImageView(
                  svgPath: ImageConstant.imgArrowleft,
                  height: getVerticalSize(
                    12.00,
                  ),
                  width: getHorizontalSize(
                    18.00,
                  ),
                  margin: getMargin(
                    top: 4,
                    bottom: 7,
                  ),
                  onTap: (){
                    if(controller.step.value == "choose_identity"){
                      controller.step.value = "choose_identity";
                      controller.accounts.value = [];
                      controller.searchController.text = "";
                      controller.indicatonController.text = "";
                      Get.back();
                    }else{
                      controller.step.value = "choose_identity";
                    }
                  },
                ),
                Padding(
                  padding: getPadding(
                    left: 62,
                  ),
                  child: Text(
                    "msg_choisissez_le_compte".tr,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.left,
                    style: AppStyle.txtPoppinsBold16Black2,
                  ),
                ),
              ],
            ),
            ...viewChooseIdentity(controller.step.value),
            SizedBox(height: MediaQuery.of(context).viewInsets.bottom,)
          ],
        )),
      ),
    );
  }

  viewChooseIdentity(String step) {
    switch (step) {
      case "choose_identity":
        return [
          Align(
            alignment: Alignment.center,
            child: Container(
              width: getHorizontalSize(
                302.00,
              ),
              margin: getMargin(
                top: 43,
              ),
              child: Text(
                "msg_veuillez_salissiez".tr,
                maxLines: null,
                textAlign: TextAlign.center,
                style: AppStyle.txtPoppinsMedium14black900,
              ),
            ),
          ),
          Container(
            width: getHorizontalSize(
              332.00,
            ),
            margin: getMargin(
              top: 28,
            ),
            padding: getPadding(
              top: 15,
              bottom: 15,
            ),
            decoration: BoxDecoration(
                color: ColorConstant.whiteA700,
                borderRadius: BorderRadius.circular(getHorizontalSize(10.00)),
                boxShadow: [
                  BoxShadow(
                      color: ColorConstant.black90033,
                      spreadRadius: getHorizontalSize(2.00),
                      blurRadius: getHorizontalSize(2.00),
                      offset: Offset(0, 11))
                ]),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CustomTextFormField(
                  width: 332,
                  focusNode: FocusNode(),
                  controller: controller.searchController,
                  hintText: "lbl_nom_du_compte".tr,
                  textInputAction: TextInputAction.done,
                  prefix: Container(
                    margin: getMargin(
                      left: 15,
                      right: 14,
                      bottom: 16,
                    ),
                    child: CustomImageView(
                      svgPath: ImageConstant.imgUser,
                    ),
                  ),
                  prefixConstraints: BoxConstraints(
                    maxHeight: getVerticalSize(
                      40.00,
                    ),
                  ),
                  onChange: (text) {
                    controller.searchUserIdentity(text);
                  },
                ),
                Padding(
                  padding: getPadding(
                    left: 19,
                    top: 15,
                    right: 11,
                    bottom: 9,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(() => controller.loading.value
                          ? Container(
                              margin: getMargin(top: 10, bottom: 10),
                              child: Row(
                                children: [
                                  CircularProgressIndicator(
                                    color: ColorConstant.indigo300,
                                  ),
                                  SizedBox(
                                    width: getSize(15),
                                  ),
                                  Container(
                                      child: Text("loading".tr,
                                          maxLines: null,
                                          textAlign: TextAlign.left,
                                          style: AppStyle
                                              .txtMontserratRomanRegular14
                                              .copyWith(
                                                  height:
                                                      getVerticalSize(2.00))))
                                ],
                              ))
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [...controller.accounts.value],
                            )),
                      Container(
                        height: getVerticalSize(
                          40.00,
                        ),
                        width: getHorizontalSize(
                          3.00,
                        ),
                        margin: getMargin(
                          top: 1,
                          bottom: 90,
                        ),
                        decoration: BoxDecoration(
                          color: ColorConstant.blueGray10001,
                          borderRadius: BorderRadius.circular(
                            getHorizontalSize(
                              1.00,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ];
      case "set_indication":
        return [
          Align(
            alignment: Alignment.center,
            child: Container(
              width: getHorizontalSize(
                302.00,
              ),
              margin: getMargin(
                top: 43,
              ),
              child: Text(
                "msg_veuillez_saisir_indication".tr,
                maxLines: null,
                textAlign: TextAlign.center,
                style: AppStyle.txtPoppinsMedium14black900,
              ),
            ),
          ),
          Container(
            width: getHorizontalSize(
              332.00,
            ),
            margin: getMargin(
              top: 28,
            ),
            padding: getPadding(
              top: 15,
              bottom: 15,
            ),
            decoration: BoxDecoration(
                color: ColorConstant.whiteA700,
                borderRadius: BorderRadius.circular(getHorizontalSize(10.00)),
                boxShadow: [
                  BoxShadow(
                      color: ColorConstant.black90033,
                      spreadRadius: getHorizontalSize(2.00),
                      blurRadius: getHorizontalSize(2.00),
                      offset: Offset(0, 11))
                ]),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CustomTextFormField(
                  width: 332,
                  focusNode: FocusNode(),
                  controller: controller.indicatonController,
                  hintText: "msg_d_crire_l_indication".tr,
                  textInputAction: TextInputAction.done,
                  maxLines: 5,
                ),
              ],
            ),
          ),
          SizedBox(height: getSize(25),),
          Container(
            width: getHorizontalSize(
              332.00,
            ),
            child: RoundedLoadingButton(
              height: getSize(50),
              child: Text("lbl_confirmer".tr,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Poppins")),
              controller: controller.btnController,
              onPressed: () {
                controller.shareMyPosition();
              },
              color: ColorConstant.indigo300,
              borderRadius: 10,
            )
            ,
          ),
        ];
      case "shared":
        return [
          CustomImageView(
            imagePath: ImageConstant.img800pxsigncheckicon,
            height: getSize(
              144.00,
            ),
            width: getSize(
              144.00,
            ),
            margin: getMargin(
              top: 24,
            ),
          ),
          Padding(
            padding: getPadding(
              top: 30,
            ),
            child: Text(
              "msg_position_partager".tr,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.left,
              style: AppStyle.txtPoppinsMedium16Black,
            ),
          ),
          CustomButton(
            height: 54,
            width: 331,
            text: "lbl_teminer".tr,
            margin: getMargin(
              top: 42,
              bottom: 7,
            ),
            onTap: (){
              Get.back();
              controller.accounts.value = [];
              controller.searchController.text = "";
              controller.indicatonController.text = "";
              controller.step.value = "choose_identity";
            },
          ),
        ];
    }
  }
}
