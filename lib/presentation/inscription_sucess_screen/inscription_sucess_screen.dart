import 'controller/inscription_sucess_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

class InscriptionSucessScreen extends GetWidget<InscriptionSucessController> {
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
                  left: 56,
                  top: 32,
                  right: 56,
                  bottom: 32,
                ),
                decoration: AppDecoration.fillIndigo30019,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: getPadding(
                        top: 29,
                      ),
                      child: Text(
                        "lbl_succ_ss".tr,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.left,
                        style: AppStyle.txtPoppinsBold16Black900.copyWith(
                          height: getVerticalSize(
                            1.00,
                          ),
                        ),
                      ),
                    ),
                    CustomImageView(
                      svgPath: ImageConstant.imgUndrawaccepttermsrelj38,
                      height: getVerticalSize(
                        197.00,
                      ),
                      width: getHorizontalSize(
                        276.00,
                      ),
                      margin: getMargin(
                        top: 38,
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
                    top: 46,
                  ),
                  child: Text(
                    "msg_inscription_r_usssie".tr,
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
              Container(
                width: getHorizontalSize(
                  328.00,
                ),
                margin: getMargin(
                  top: 11,
                ),
                child: Text(
                  "msg_vous_pouvez_mainteannt".tr,
                  maxLines: null,
                  textAlign: TextAlign.left,
                  style: AppStyle.txtPoppinsRegular16.copyWith(
                    height: getVerticalSize(
                      1.5,
                    ),
                  ),
                ),
              ),
              CustomButton(
                height: 54,
                width: 331,
                text: "lbl_me_connecter".tr,
                margin: getMargin(
                  top: 37,
                  bottom: 5,
                ),
                onTap: (){
                  Get.offNamedUntil(AppRoutes.connexionScreen, (route) => false);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
