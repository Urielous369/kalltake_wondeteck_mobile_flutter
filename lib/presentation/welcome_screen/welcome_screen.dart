import 'controller/welcome_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

class WelcomeScreen extends GetWidget<WelcomeController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                    imagePath: ImageConstant.imgGroup1,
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
            Container(
              width: getHorizontalSize(
                220.00,
              ),
              margin: getMargin(
                left: 29,
                top: 39,
              ),
              child: Text(
                "msg_bienvenue_sur_votre".tr,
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
              padding: getPadding(
                left: 29,
                top: 9,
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
            CustomButton(
              height: 54,
              width: 331,
              text: "lbl_inscription".tr,
              margin: getMargin(
                top: 38,
              ),
              variant: ButtonVariant.OutlineBlueGrey800,
              fontStyle: ButtonFontStyle.PoppinsBold16White,
              alignment: Alignment.center,
              onTap: () {
                Get.toNamed(AppRoutes.inscriptionClientPhoneScreen,
                    arguments: [controller.type_account.value]);
              },
            ),
            CustomButton(
              height: 54,
              width: 331,
              text: "lbl_connexion".tr,
              margin: getMargin(
                top: 26,
                bottom: 5,
              ),
              variant: ButtonVariant.OutlineIndigo300,
              fontStyle: ButtonFontStyle.PoppinsBold16Indigo300,
              alignment: Alignment.center,
              onTap: () {
                Get.toNamed(AppRoutes.connexionScreen);
              },
            ),
            SizedBox(
              height: getSize(20),
            ),
          ],
        ),
      ),
    );
  }
}
