import 'package:pinput/pinput.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';

import 'controller/validation_code_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/app_bar/custom_app_bar.dart';

class ValidationCodeScreen extends GetWidget<ValidationCodeController> {
  final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: TextStyle(
          fontSize: 20, color: threeColor, fontWeight: FontWeight.w600),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(width: 1.0, color: ColorConstant.indigo3007f),
        ),
      ));

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorConstant.whiteA700,
        body: Container(
          width: size.width,
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                      width: size.width,
                      padding: getPadding(top: 32, bottom: 32),
                      decoration: AppDecoration.fillIndigo30019,
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            CustomAppBar(
                                height: getVerticalSize(56.00),
                                leadingWidth: 47,
                                leading: AppbarImage(
                                    height: getVerticalSize(12.00),
                                    width: getHorizontalSize(18.00),
                                    svgPath: ImageConstant.imgArrowleft,
                                    margin:
                                        getMargin(left: 29, top: 6, bottom: 5),
                                    onTap: onTapArrowleft1),
                                centerTitle: true,
                                title:
                                    AppbarTitle(text: "lbl_confirmation".tr)),
                            CustomImageView(
                                svgPath: ImageConstant.imgUndrawchattingrej55r,
                                height: getVerticalSize(197.00),
                                width: getHorizontalSize(235.00),
                                margin: getMargin(top: 38))
                          ])),
                  Align(
                      alignment: Alignment.centerLeft,
                      child: Obx(() => Container(
                          width: getHorizontalSize(315.00),
                          margin: getMargin(left: 29, top: 46),
                          child: Text(
                              "msg_merci_de_saisir".tr +
                                  controller.phoneNumber.value,
                              maxLines: null,
                              textAlign: TextAlign.left,
                              style: AppStyle.txtPoppinsRegular16
                                  .copyWith(height: getVerticalSize(1.5)))))),
                  Padding(
                      padding: getPadding(top: 9),
                      child: Pinput(
                        defaultPinTheme: defaultPinTheme,
                        length: 6,
                        pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                        showCursor: true,
                        controller: controller.otpController.value,
                        onCompleted: (pin) {
                          controller.otpController.value.text = pin;
                          print("pin " + pin);
                        },
                        validator: (value) {
                          if (value!.isEmpty) {
                            controller.btnController.stop();
                            return "Veuillez saisir le code de vérification";
                          } else if (value.length < 6) {
                            controller.btnController.stop();
                            return "Le code de vérirification doit être de 6 chiffres";
                          }
                          return null;
                        },
                      )),
                  Container(
                    height: getVerticalSize(54.00),
                    width: getHorizontalSize(331.00),
                    margin: getMargin(top: 39),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Align(
                            alignment: Alignment.center,
                            child: Container(
                                margin: getMargin(left: 135, right: 136),
                                decoration: AppDecoration.outlineBlack90033,
                                child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text("lbl_valider".tr,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.left,
                                          style: AppStyle
                                              .txtPoppinsBold16WhiteA700
                                              .copyWith(
                                                  height:
                                                      getVerticalSize(1.00)))
                                    ]))),
                        RoundedLoadingButton(
                          width: size.width * 0.82,
                          height: getSize(50),
                          child: Text("lbl_suivant".tr,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "Poppins")),
                          controller: controller.btnController,
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              _formKey.currentState!.save();

                              controller.validation();
                            }
                          },
                          color: ColorConstant.indigo300,
                          borderRadius: 10,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: getPadding(top: 20),
                    child: Obx(() {
                      // Convertir les secondes en minutes et secondes
                      int minutes = controller.remainingTime.value ~/ 60;
                      int seconds = controller.remainingTime.value % 60;

                      // Vérifier si le temps est écoulé
                      if (controller.remainingTime.value > 0) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Code valable pendant : ",
                              style: TextStyle(
                                color: ColorConstant.black900,
                                fontSize: getFontSize(16),
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Text(
                              "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}",
                              style: TextStyle(
                                color: ColorConstant.indigo300,
                                fontSize: getFontSize(16),
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          ],
                        );
                      } else {
                        // Quand le temps est écoulé
                        return InkWell(
                          onTap: controller.canResendCode.value
                              ? () => controller.resendCode()
                              : null,
                          child: Text(
                            "msg_me_renvoyer_le_code".tr,
                            style: TextStyle(
                              color: controller.canResendCode.value
                                  ? ColorConstant.indigo300
                                  : Colors.grey,
                              fontSize: getFontSize(16),
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        );
                      }
                    }),
                  ),
                  SizedBox(
                    height: getSize(15),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).viewInsets.bottom,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  onTapArrowleft1() {
    Get.back();
  }
}
