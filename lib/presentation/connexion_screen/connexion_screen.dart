import 'package:flutter/gestures.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:super_tooltip/super_tooltip.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/privacy_policy_screen/controller/privacy_policy_controller.dart';
import 'package:zpickup_mobile/presentation/terms_conditions_screen/controller/terms_conditions_controller.dart';

import '../../widgets/custom_drop_down_country.dart';
import 'controller/connexion_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/custom_text_form_field.dart';

class ConnexionScreen extends StatefulWidget {
  @override
  State<ConnexionScreen> createState() => _ConnexionScreenState();
}

class _ConnexionScreenState extends State<ConnexionScreen> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final PrivacyPolicyController privacyPolicyController =
      Get.put(PrivacyPolicyController());
  final TermsConditionsController termsConditionsController =
      Get.put(TermsConditionsController());
  final ConnexionController controller = Get.put(ConnexionController());

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 500), () {
      if (mounted) {
        controller.superTooltipcontroller.showTooltip();
      }
    });
  }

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
                          Text("Connexion", style: TextStyle(
                              color: ColorConstant.indigo300,
                              fontSize: 25,
                              fontWeight: FontWeight.w700
                          ),)
                        ],
                      ),
                    ),

                    Container(
                      width: getHorizontalSize(
                        274.00,
                      ),
                      margin: getMargin(
                        left: 29,
                        top: 14,
                      ),
                      child: Text(
                        "msg_veuillez_renseigner".tr,
                        maxLines: null,
                        textAlign: TextAlign.left,
                        style: AppStyle.txtPoppinsRegular16.copyWith(
                          height: getVerticalSize(
                            1.00,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: getPadding(
                        left: 29,
                        top: 35,
                      ),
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
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        height: getVerticalSize(
                          1.00,
                        ),
                        width: getHorizontalSize(
                          290.00,
                        ),
                        margin: getMargin(
                          top: 0,
                          right: 29,
                        ),
                        decoration: BoxDecoration(
                          color: ColorConstant.indigo3007f,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Padding(
                        padding: getPadding(
                          top: 43,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomImageView(
                              svgPath: ImageConstant.imgLock,
                              height: getSize(
                                20.00,
                              ),
                              width: getSize(
                                20.00,
                              ),
                              margin: getMargin(
                                bottom: 20,
                              ),
                            ),
                            Obx(
                              () => CustomTextFormField(
                                width: 295,
                                focusNode: FocusNode(),
                                controller: controller.passwordController,
                                hintText: "lbl_mot_de_passe".tr,
                                margin: getMargin(
                                  left: 13,
                                  top: 4,
                                ),
                                textInputAction: TextInputAction.done,
                                isObscureText:
                                    !controller.isPasswordVisible.value,
                                suffix: InkWell(
                                  radius: 25,
                                  onTap: () {
                                    controller.isPasswordVisible.value =
                                        !controller.isPasswordVisible.value;
                                  },
                                  child: Icon(
                                    controller.isPasswordVisible.value
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                    color: ColorConstant.indigo300,
                                  ),
                                ),
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    controller.btnController.stop();
                                    return 'msg_mot_de_passe_requis'.tr;
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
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
                                    checkColor: Colors.white,
                                    fillColor:
                                        MaterialStateProperty.resolveWith(
                                            getColor),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(5)),
                                    value: controller.is_checked.value,
                                    onChanged: controller.toggleCheckbox,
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
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 29,
                        vertical: 15
                      ),
                      child: GestureDetector(
                          child: SuperTooltip(
                              showBarrier: true,
                              popupDirection: TooltipDirection.up,
                              controller: controller.superTooltipcontroller,
                              content: Text(
                                "KallTake utilise la localisation en arrière-plan afin de fournir des services essentiels, même lorsque l'application n'est pas activement utilisée.\n"
                                "Cette collecte se fait uniquement avec votre consentement et dans le respect des règles de confidentialité.\n"
                                "Vous pouvez désactiver cette autorisation à tout moment dans les paramètres de votre appareil.",
                                softWrap: true,
                                style: TextStyle(color: Colors.black),
                              ),
                              child: _buildWarningBar())),
                    ),
                    Padding(
                      padding: getPadding(left: 30, right: 29),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Obx(
                            () => RoundedLoadingButton(
                              width: size.width * 0.82,
                              height: getSize(50),
                              child: Text("lbl_me_connecter".tr,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Poppins")),
                              controller: controller.btnController,
                              onPressed: controller.is_checked.value
                                  ? () {
                                      if (controller.phoneNumberController.text
                                              .length !=
                                          10) {
                                        controller.btnController.stop();
                                        appSnackBar(
                                            "error",
                                            "Erreur",
                                            "msg_num_ro_de_t_l_phone_required"
                                                .tr);
                                        return;
                                      }
                                      _formKey.currentState!.save();
                                      controller.signIn();
                                    }
                                  : null,
                              color: ColorConstant.indigo300,
                              borderRadius: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Center(
                      child: InkWell(
                        onTap: () {
                          Get.toNamed(AppRoutes.forgotPasswordPhoneScreen,
                              arguments: [controller.type_account.value]);
                        },
                        child: Container(
                            width: getHorizontalSize(291.00),
                            margin: getMargin(top: 40),
                            child: RichText(
                                text: TextSpan(children: [
                                  TextSpan(
                                      text: 'text_mot_de_passe_oublie'.tr,
                                      style: TextStyle(
                                          color: ColorConstant.black900,
                                          fontSize: getFontSize(16),
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.w400,
                                          height: getVerticalSize(1.00))),
                                  TextSpan(
                                      text: 'text_clic_ici'.tr,
                                      style: TextStyle(
                                          color: ColorConstant.indigo300,
                                          fontSize: getFontSize(16),
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.w700,
                                          height: getVerticalSize(1.5)))
                                ]),
                                textAlign: TextAlign.center)),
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
              )),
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

  Widget _buildWarningBar() {
    return Container(
      margin: EdgeInsets.only(bottom: size.height / 70),
      child: Column(
        children: [
          Chip(
            backgroundColor: Colors.deepOrange.withOpacity(0.8),
            avatar: CircleAvatar(
              backgroundColor: Colors.deepOrange.withOpacity(0.8),
              child: Icon(
                Icons.warning_amber_outlined,
                color: Colors.white,
                size: 15,
              ),
            ),
            label: Text(
              'KallTake utilise la localisation en arrière-plan...',
              textAlign: TextAlign.justify,
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'Poppins',
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color getColor(Set<MaterialState> states) {
    const Set<MaterialState> interactiveStates = <MaterialState>{
      MaterialState.pressed,
      MaterialState.hovered,
      MaterialState.focused,
    };
    if (states.any(interactiveStates.contains)) {
      return ColorConstant.indigo300;
    }
    return ColorConstant.indigo300;
  }
}
