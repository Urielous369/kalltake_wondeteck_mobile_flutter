import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/image_constant.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/presentation/forgot_password_screen/controller/forgot_password_controller.dart';
import 'package:zpickup_mobile/theme/app_style.dart';
import 'package:zpickup_mobile/widgets/custom_image_view.dart';
import 'package:zpickup_mobile/widgets/custom_text_form_field.dart';

class ForgotPasswordScreen extends GetWidget<ForgotPasswordController> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstant.whiteA700,
      body: Container(
        width: size.width,
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  width: size.width,
                  padding: getPadding(
                    left: 80,
                    top: 32,
                    right: 80,
                    bottom: 32,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      CustomImageView(
                          imagePath:
                          ImageConstant.imgKallTakeLogo1,
                          height: getVerticalSize(70.00),
                          width: getHorizontalSize(70.00),
                          margin: getMargin(top: 37, bottom: 25)),
                      Text("Réinitialiser le mot de passe",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: ColorConstant.indigo300,
                          fontSize: 25,
                          fontWeight: FontWeight.w700
                      ),)
                    ],
                  ),
                ),
                Padding(
                  padding: getPadding(
                    left: 26,
                  ),
                  child: Row(
                    children: [
                      CustomImageView(
                        svgPath: ImageConstant.imgLock,
                        height: getSize(
                          24.00,
                        ),
                        width: getSize(
                          24.00,
                        ),
                      ),
                      Padding(
                        padding: getPadding(
                          top: 2,
                        ),
                        child: CustomTextFormField(
                          width: 295,
                          focusNode: FocusNode(),
                          controller: controller.newPasswordController,
                          hintText: "lbl_nouveau".tr,
                          margin: getMargin(
                            left: 13,
                            top: 4,
                          ),
                          isObscureText: !controller.isNewPasswordVisible.value,
                          suffix: InkWell(
                            radius: 25,
                            onTap: () {
                              controller.isNewPasswordVisible.value =
                                  !controller.isNewPasswordVisible.value;
                            },
                            child: Icon(
                              controller.isNewPasswordVisible.value
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: ColorConstant.indigo300,
                            ),
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              controller.btnController.stop();
                              return 'lbl_nouveau'.tr;
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: getPadding(
                    left: 26,
                    top: 39,
                  ),
                  child: Row(
                    children: [
                      CustomImageView(
                        svgPath: ImageConstant.imgLock,
                        height: getSize(
                          24.00,
                        ),
                        width: getSize(
                          24.00,
                        ),
                      ),
                      Padding(
                        padding: getPadding(
                          top: 2,
                        ),
                        child: CustomTextFormField(
                          width: 295,
                          focusNode: FocusNode(),
                          controller: controller.confirmNewPasswordController,
                          hintText: "lbl_confirmer_nouveau".tr,
                          margin: getMargin(
                            left: 13,
                            top: 4,
                          ),
                          isObscureText:
                              !controller.isConfirmNewPasswordVisible.value,
                          suffix: InkWell(
                            radius: 25,
                            onTap: () {
                              controller.isConfirmNewPasswordVisible.value =
                                  !controller.isConfirmNewPasswordVisible.value;
                            },
                            child: Icon(
                              controller.isConfirmNewPasswordVisible.value
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: ColorConstant.indigo300,
                            ),
                          ),
                          validator: (value) {
                            if (value !=
                                controller.newPasswordController.text) {
                              controller.btnController.stop();
                              return 'msg_confirm_mot_de_passe'.tr;
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: getPadding(left: 30, right: 29, bottom: 40, top: 50),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RoundedLoadingButton(
                        width: size.width * 0.8,
                        height: getSize(50),
                        child: Text("lbl_valider".tr,
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Poppins")),
                        controller: controller.btnController,
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            _formKey.currentState!.save();

                            controller.updatePassword();
                          }
                        },
                        color: ColorConstant.indigo300,
                        borderRadius: 10,
                      )
                    ],
                  ),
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
    );
  }

  Color getColor(Set<WidgetState> states) {
    const Set<WidgetState> interactiveStates = <WidgetState>{
      WidgetState.pressed,
      WidgetState.hovered,
      WidgetState.focused,
    };
    if (states.any(interactiveStates.contains)) {
      return ColorConstant.indigo300;
    }
    return ColorConstant.indigo300;
  }
}
