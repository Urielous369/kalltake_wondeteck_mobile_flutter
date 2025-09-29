import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/image_constant.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/presentation/connexion_screen/widgets/change_pin_bottom_sheet.dart';
import 'package:zpickup_mobile/presentation/infos_screen/controller/infos_controller.dart';
import 'package:zpickup_mobile/theme/app_decoration.dart';
import 'package:zpickup_mobile/theme/app_style.dart';
import 'package:zpickup_mobile/widgets/custom_image_view.dart';
import 'package:zpickup_mobile/widgets/custom_text_form_field.dart';

class ChangePasswordBottomSheet extends GetWidget<InfosController> {
  ChangePasswordBottomSheet({Key? key}) : super(key: key);

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: getPadding(
        left: 29,
        top: 27,
        right: 29,
        bottom: 27,
      ),
      decoration: AppDecoration.fillGray100.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder10,
      ),
      height: size.height * 0.45,
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text("Rénitialistaion du mot de passe",
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.left,
                  style: AppStyle.txtPoppinsBold14Red400
                      .copyWith(height: getVerticalSize(1.00))),
              SizedBox(
                height: 20,
              ),
              Text("Veuillez saisir votre nouveau mot de passe et le confirmer",
                  overflow: TextOverflow.clip,
                  textAlign: TextAlign.center,
                  style: AppStyle.txtPoppinsRegular30
                      .copyWith(height: getVerticalSize(1.00))),
              SizedBox(
                height: 20,
              ),
              Column(
                children: [
                  Padding(
                    padding: getPadding(top: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomImageView(
                            svgPath: ImageConstant.imgLock,
                            height: getSize(24.00),
                            width: getSize(24.00),
                            margin: getMargin(bottom: 16)),
                        Obx(() => CustomTextFormField(
                          width: 295,
                          focusNode: FocusNode(),
                          controller: controller.group123Controller,
                          hintText: "lbl_mot_de_passe".tr,
                          isObscureText: !controller.isPasswordVisible.value,
                          margin: getMargin(top: 4),
                          suffix: InkWell(
                            radius: 25,
                            onTap: () {
                              controller.isPasswordVisible.value = !controller.isPasswordVisible.value;
                            },
                            child: Icon(
                              controller.isPasswordVisible.value
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: ColorConstant.indigo300,
                            ),
                          ),
                          validator: (value) {
                            if (controller.group123Controller.text.isEmpty) {
                              controller.btnController.stop();
                              return 'msg_mot_de_passe_requis'.tr;
                            }
                            return null;
                          },
                        )),
                      ],
                    ),
                  ),
                  Padding(
                    padding: getPadding(top: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomImageView(
                            svgPath: ImageConstant.imgLock,
                            height: getSize(24.00),
                            width: getSize(24.00),
                            margin: getMargin(bottom: 16)),
                        Obx(() => CustomTextFormField(
                          width: 295,
                          focusNode: FocusNode(),
                          controller: controller.group124Controller,
                          hintText: "msg_conf_mot_de_passe".tr,
                          isObscureText: !controller.isConfPasswordVisible.value,
                          margin: getMargin(top: 4),
                          suffix: InkWell(
                            radius: 25,
                            onTap: () {
                              controller.isConfPasswordVisible.value = !controller.isConfPasswordVisible.value;
                            },
                            child: Icon(
                              controller.isConfPasswordVisible.value
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: ColorConstant.indigo300,
                            ),
                          ),
                          validator: (value) {
                            if (value != controller.group123Controller.text) {
                              controller.btnController.stop();
                              return 'msg_confirm_mot_de_passe'.tr;
                            }
                            return null;
                          },
                        )),
                      ],
                    ),
                  ),
                  Padding(
                    padding: getPadding(top: 35),
                    child: RoundedLoadingButton(
                      width: size.width * 0.8,
                      height: getSize(50),
                      child: Text("lbl_suivant".tr,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Poppins")),
                      controller: controller.btnController,
                      onPressed: () {
                        if (_formKey.currentState!.validate())
                          _formKey.currentState!.save();

                        if (!controller.group123Controller.text.isEmpty &&
                            !(controller.group123Controller.text !=
                                controller.group124Controller.text)) {
                          Navigator.pop(context);
                          controller.updatePassword();

                          Get.bottomSheet(
                              ChangePinBottomSheet(),
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              enableDrag: false,
                              isDismissible: false
                          );

                          controller.group123Controller.text = '';
                          controller.group124Controller.text = '';
                        }
                      },
                      color: ColorConstant.indigo300,
                      borderRadius: 10,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
