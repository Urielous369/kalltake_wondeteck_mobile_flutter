import 'dart:core';

import 'controller/choose_type_account_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

class ChooseTypeAccountScreen extends GetWidget<ChooseTypeAccountController> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorConstant.whiteA700,
        body: Container(
          width: size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: size.width,
                padding: getPadding(
                  left: 83,
                  top: 32,
                  right: 83,
                  bottom: 32,
                ),
                decoration: AppDecoration.fillIndigo30019,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CustomImageView(
                      svgPath: ImageConstant.imgUndrawmylocationrer52x,
                      height: getVerticalSize(
                        197.00,
                      ),
                      width: getHorizontalSize(
                        222.00,
                      ),
                      margin: getMargin(
                        top: 92,
                      ),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: getPadding(
                    left: 29,
                    top: 42,
                  ),
                  child: Text(
                    "msg_votre_type_de_porfil".tr,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.left,
                    style: AppStyle.txtPoppinsBold30.copyWith(
                      height: getVerticalSize(
                        1.00,
                      ),
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: getPadding(
                    left: 29,
                    top: 11,
                  ),
                  child: Text(
                    "msg_faites_un_choix".tr,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.left,
                    style: AppStyle.txtPoppinsRegular16.copyWith(
                      height: getVerticalSize(
                        1.00,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: getSize(17),),
              Obx(() => chooseLineView(controller.choose_type_account.value==typeAccountClient, "msg_je_suis_un_client", typeAccountClient)),
              Obx(() => chooseLineView(controller.choose_type_account.value==typeAccountDeliverer, "msg_je_suis_un_livreur", typeAccountDeliverer)),

              CustomButton(
                height: 54,
                width: 331,
                text: "lbl_continuer".tr,
                margin: getMargin(
                  top: 40,
                  bottom: 5,
                ),
                onTap: (){
                  controller.userSession.type_account.value = controller.choose_type_account.value;
                  Get.toNamed(AppRoutes.welcomeScreen, arguments: [controller.choose_type_account.value]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  chooseLineView(bool selected, String texte, String newValue){
    switch(selected){
      case true:
        return Container(
          margin: getMargin(
            left: 30,
            top: 21,
            right: 29,
          ),
          padding: getPadding(
            left: 18,
            top: 14,
            right: 18,
            bottom: 14,
          ),
          decoration: AppDecoration.fillDeeporange100.copyWith(
            borderRadius: BorderRadiusStyle.roundedBorder10,
          ),
          child: InkWell(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: getPadding(
                    left: 9,
                  ),
                  child: Text(
                    "$texte".tr,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.left,
                    style: AppStyle.txtPoppinsBold16.copyWith(
                      height: getVerticalSize(
                        1.00,
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: getMargin(
                    top: 2,
                    bottom: 2,
                  ),
                  padding: getPadding(
                    all: 4,
                  ),
                  decoration: AppDecoration.outlineIndigo300.copyWith(
                    borderRadius: BorderRadiusStyle.roundedBorder10,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        height: getSize(
                          12.00,
                        ),
                        width: getSize(
                          12.00,
                        ),
                        decoration: BoxDecoration(
                          color: ColorConstant.indigo300,
                          borderRadius: BorderRadius.circular(
                            getHorizontalSize(
                              6.00,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            onTap: (){
              controller.choose_type_account.value = newValue;
            },
          ),
        );
      case false:
        return Container(
          margin: getMargin(
            left: 30,
            top: 21,
            right: 29,
          ),
          padding: getPadding(
            left: 18,
            top: 14,
            right: 18,
            bottom: 14,
          ),
          decoration: AppDecoration.outlineIndigo3001.copyWith(
            borderRadius: BorderRadiusStyle.roundedBorder10,
          ),
          child: InkWell(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: getPadding(
                    left: 9,
                  ),
                  child: Text(
                    "$texte".tr,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.left,
                    style: AppStyle.txtPoppinsRegular16Indigo300.copyWith(
                      height: getVerticalSize(
                        1.00,
                      ),
                    ),
                  ),
                ),
                Container(
                  height: getSize(
                    20.00,
                  ),
                  width: getSize(
                    20.00,
                  ),
                  margin: getMargin(
                    top: 2,
                    bottom: 2,
                  ),
                  decoration: BoxDecoration(
                    color: ColorConstant.whiteA700,
                    borderRadius: BorderRadius.circular(
                      getHorizontalSize(
                        10.00,
                      ),
                    ),
                    border: Border.all(
                      color: ColorConstant.indigo300,
                      width: getHorizontalSize(
                        2.00,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            onTap: (){
              controller.choose_type_account.value = newValue;
            },
          ),
        );
    }
  }

}
