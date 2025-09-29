import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/forgot_password_phone_screen/controller/forgot_password_phone_controller.dart';

import '../../widgets/custom_drop_down_country.dart';
import '../../widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/app_bar/custom_app_bar.dart';

class ForgotPasswordPhoneScreen
    extends GetWidget<ForgotPasswordPhoneController> {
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
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                    width: size.width,
                    padding: getPadding(top: 32, bottom: 32),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [

                          CustomImageView(
                              imagePath:
                              ImageConstant.imgKallTakeLogo1,
                              height: getVerticalSize(70.00),
                              width: getHorizontalSize(70.00),
                              margin: getMargin(top: 37, bottom: 25)),
                          Text("Mot de passe oublié", style: TextStyle(
                              color: ColorConstant.indigo300,
                              fontSize: 25,
                              fontWeight: FontWeight.w700
                          ),)
                        ])),
                Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                        width: getHorizontalSize(294.00),
                        margin: getMargin(left: 29, top: 45),
                        child: Text("msg_saissisez_votre".tr,
                            maxLines: null,
                            textAlign: TextAlign.left,
                            style: AppStyle.txtPoppinsRegular16
                                .copyWith(height: getVerticalSize(1.00))))),
                Container(
                  width: getHorizontalSize(332.00),
                  margin: getMargin(left: 29, top: 36, right: 29),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadiusStyle.roundedBorder10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        padding: getPadding(
                          top: 14,
                        ),
                        decoration: AppDecoration.outlineWhiteA700.copyWith(
                            borderRadius: BorderRadiusStyle.roundedBorder10),
                        child: Row(
                          children: [
                            Container(
                              child: Obx(
                                () => CustomDropDownCountry(
                                  width: 90,
                                  focusNode: FocusNode(),
                                  hintText: "lbl_229".tr,
                                  margin: getMargin(
                                    left: 6,
                                    top: 0,
                                    bottom: 0,
                                  ),
                                  decorationCustom: InputDecoration(
                                    border: InputBorder.none,
                                  ),
                                  items: controller.countries.value,
                                  selected_item:
                                      controller.dropDownValueCountry.value,
                                  onChanged: (value) {
                                    controller.onSelected(value);
                                  },
                                ),
                              ),
                            ),
                            CustomTextFormField(
                              width: 200,
                              focusNode: FocusNode(),
                              controller: controller.phoneNumberController,
                              hintText: "msg_num_ro_de_t_l_phone".tr,
                              fontStyle: null,
                              textInputType: TextInputType.number,
                              variant: TextFormFieldVariant.None,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  controller.btnController.stop();
                                  return 'msg_rensigner_num'.tr;
                                }
                                if (value.length != 10) {
                                  controller.btnController.stop();
                                  return 'msg_num_ro_de_t_l_phone_required'.tr;
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: getVerticalSize(1.00),
                        width: getHorizontalSize(320.00),
                        decoration:
                            BoxDecoration(color: ColorConstant.indigo3007f),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 39,
                ),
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
                    if (controller.phoneNumberController.text.length != 10) {
                      controller.btnController.stop();
                      appSnackBar("error", "Erreur",
                          "msg_num_ro_de_t_l_phone_required".tr);
                      return;
                    }
                    _formKey.currentState!.save();

                    controller.sendPhoneNumber();
                  },
                  color: ColorConstant.indigo300,
                  borderRadius: 10,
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

  onTapArrowleft() {
    Get.back();
  }
}
