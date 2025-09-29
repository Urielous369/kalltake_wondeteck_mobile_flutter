import 'package:flutter/gestures.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/inscription_client_infos_screen/widgets/terms_conditions_widget.dart';
import 'package:zpickup_mobile/presentation/privacy_policy_screen/controller/privacy_policy_controller.dart';
import 'package:zpickup_mobile/presentation/terms_conditions_screen/controller/terms_conditions_controller.dart';

import '../../widgets/custom_drop_down_country.dart';
import '../../widgets/custom_text_form_field.dart';
import 'controller/inscription_client_phone_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/app_bar/custom_app_bar.dart';

class InscriptionClientPhoneScreen
    extends GetWidget<InscriptionClientPhoneController> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final PrivacyPolicyController privacyPolicyController =
      Get.put(PrivacyPolicyController());
  final TermsConditionsController termsConditionsController =
      Get.put(TermsConditionsController());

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
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            /*CustomAppBar(
                                height: getVerticalSize(56.00),
                                leadingWidth: 47,
                                leading: AppbarImage(
                                    height: getVerticalSize(12.00),
                                    width: getHorizontalSize(18.00),
                                    svgPath: ImageConstant.imgArrowleft,
                                    margin:
                                        getMargin(left: 29, top: 5, bottom: 5),
                                    onTap: onTapArrowleft),
                                centerTitle: true,
                                title: AppbarTitle(text: "lbl_retour".tr)),*/
                            CustomImageView(
                                imagePath:
                                    ImageConstant.imgKallTakeLogo1,
                                height: getVerticalSize(70.00),
                                width: getHorizontalSize(70.00),
                                margin: getMargin(top: 37, bottom: 25)),
                            Text("Créer un compte", style: TextStyle(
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
                                child: Obx(() => CustomDropDownCountry(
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
                                    )),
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
                                    return 'msg_num_ro_de_t_l_phone_required'
                                        .tr;
                                  }
                                  return null;
                                },
                              )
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
                  Align(
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Obx(() => Container(
                              width: 20,
                              child: Transform.scale(
                                scale: 0.8,
                                child: Checkbox(
                                  checkColor: ColorConstant.whiteA700,
                                  fillColor:
                                      WidgetStateProperty.resolveWith(getColor),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5)),
                                  value: controller.is_checked.value,
                                  onChanged: (bool? value) {
                                    controller.is_checked.value = value!;
                                  },
                                ),
                              ),
                            )),
                        Container(
                          width: getHorizontalSize(
                            282.00,
                          ),
                          margin: getMargin(left: 16, top: 10),
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "J'ai lu, compris et j'accepte les ",
                                  style: TextStyle(
                                      color: ColorConstant.black900,
                                      fontSize: getFontSize(14),
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w400,
                                      height: getVerticalSize(2.5)),
                                ),
                                TextSpan(
                                  text: "Termes et Conditions",
                                  style: TextStyle(
                                    color: ColorConstant.indigo300,
                                    fontSize: getFontSize(14),
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    height: getVerticalSize(1.50),
                                    decoration: TextDecoration.underline,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      // Utilisation du controller pour afficher les termes et conditions
                                      showTermsConditions();
                                    },
                                ),
                                TextSpan(
                                  text: " d'utilisation ainsi que les ",
                                  style: TextStyle(
                                    color: ColorConstant.black900,
                                    fontSize: getFontSize(14),
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    height: getVerticalSize(1.00),
                                  ),
                                ),
                                TextSpan(
                                  text: "Politiques de Confidentialité",
                                  style: TextStyle(
                                    color: ColorConstant.indigo300,
                                    fontSize: getFontSize(14),
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    height: getVerticalSize(1.00),
                                    decoration: TextDecoration.underline,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      // Utilisation du controller pour afficher la politique de confidentialité
                                      showPrivacyPolicy();
                                    },
                                ),
                              ],
                            ),
                            textAlign: TextAlign.left,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 39,
                  ),
                  Obx(
                    () => RoundedLoadingButton(
                      width: size.width * 0.82,
                      height: getSize(50),
                      child: Text("lbl_suivant".tr,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Poppins")),
                      controller: controller.btnController,
                      onPressed: controller.is_checked.value
                          ? () {
                              if (controller
                                      .phoneNumberController.text.length !=
                                  10) {
                                controller.btnController.stop();
                                appSnackBar("error", "Erreur",
                                    "msg_num_ro_de_t_l_phone_required".tr);
                                return;
                              }
                              _formKey.currentState!.save();
                              controller.signUp();
                            }
                          : null,
                      color: ColorConstant.indigo300,
                      borderRadius: 10,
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
      ),
    );
  }

  // Méthode pour afficher les termes et conditions
  void showTermsConditions() {
    if (termsConditionsController.termsConditions.isNotEmpty) {
      Get.bottomSheet(
        Container(
          width: double.infinity,
          height: height * 0.8,
          decoration: BoxDecoration(
              color: ColorConstant.whiteA700,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20), topRight: Radius.circular(20))),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: height * 0.05,
                decoration: BoxDecoration(
                    color: ColorConstant.indigo300,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(18),
                        topRight: Radius.circular(18))),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: Icon(
                        Icons.arrow_back_rounded,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(
                      width: width * 0.08,
                    ),
                    HtmlWidget(
                      termsConditionsController.termsConditions["title"] ??
                          "Termes et Conditions",
                      textStyle: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  child: HtmlWidget(
                    termsConditionsController.termsConditions["description"] ??
                        "",
                    customStylesBuilder: (element) {
                      if (element.localName == 'h2') {
                        return {
                          'color': ColorConstant.indigo300.toString(),
                          'font-size': '18px',
                          'font-weight': 'bold',
                          'margin-top': '16px',
                          'margin-bottom': '8px',
                        };
                      }
                      if (element.localName == 'p') {
                        return {
                          'color': '#000000DE',
                          'font-size': '14px',
                          'margin-bottom': '12px',
                        };
                      }
                      return null;
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        isScrollControlled: true,
      );
    }
  }

  // Méthode pour afficher la politique de confidentialité
  void showPrivacyPolicy() {
    if (privacyPolicyController.privacyPolicy.isNotEmpty) {
      Get.bottomSheet(
        Container(
          width: double.infinity,
          height: height * 0.8,
          decoration: BoxDecoration(
              color: ColorConstant.whiteA700,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20), topRight: Radius.circular(20))),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: height * 0.05,
                decoration: BoxDecoration(
                    color: ColorConstant.indigo300,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(18),
                        topRight: Radius.circular(18))),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: Icon(
                        Icons.arrow_back_rounded,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(
                      width: width * 0.08,
                    ),
                    HtmlWidget(
                      privacyPolicyController.privacyPolicy["title"] ??
                          "Politique de Confidentialité",
                      textStyle: TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  child: HtmlWidget(
                    privacyPolicyController.privacyPolicy["description"] ?? "",
                    customStylesBuilder: (element) {
                      if (element.localName == 'h2') {
                        return {
                          'color': ColorConstant.indigo300.toString(),
                          'font-size': '18px',
                          'font-weight': 'bold',
                          'margin-top': '16px',
                          'margin-bottom': '8px',
                        };
                      }
                      if (element.localName == 'p') {
                        return {
                          'color': '#000000DE',
                          'font-size': '14px',
                          'margin-bottom': '12px',
                        };
                      }
                      return null;
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        isScrollControlled: true,
      );
    }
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

  onTapArrowleft() {
    Get.back();
  }
}
