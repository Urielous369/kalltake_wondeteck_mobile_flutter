import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/presentation/inscription_client_infos_screen/widgets/terms_conditions_widget.dart';

import 'controller/inscription_client_infos_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/custom_text_form_field.dart';

class InscriptionClientInfosScreen
    extends GetWidget<InscriptionClientInfosController> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _selectDate(BuildContext context) async {
    final DateTime now = DateTime.now();
    final DateTime eighteenYearsAgo = DateTime(
      now.year - 18,
      now.month,
      now.day,
    );

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: eighteenYearsAgo,
      firstDate: DateTime(1900),
      lastDate: eighteenYearsAgo,
      locale: const Locale("fr", "FR"),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: ColorConstant.indigo300,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      // Vérification supplémentaire de l'âge
      if (_calculateAge(picked) < 18) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Vous devez avoir au moins 18 ans'.tr),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      String formattedDate = "${picked.day}/${picked.month}/${picked.year}";
      controller.birthdayController.text = formattedDate;
    }
  }

  // Méthode pour calculer l'âge
  int _calculateAge(DateTime birthDate) {
    DateTime currentDate = DateTime.now();
    int age = currentDate.year - birthDate.year;

    // Ajustez l'âge si l'anniversaire n'est pas encore passé cette année
    if (currentDate.month < birthDate.month ||
        (currentDate.month == birthDate.month &&
            currentDate.day < birthDate.day)) {
      age--;
    }

    return age;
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
                      height: getVerticalSize(
                        230.00,
                      ),
                      width: size.width,
                      child: Stack(
                        alignment: Alignment.bottomLeft,
                        children: [
                          CustomImageView(
                            imagePath: ImageConstant.motifKallTke,
                            height: getVerticalSize(
                              230.00,
                            ),
                            width: getHorizontalSize(
                              390.00,
                            ),
                            alignment: Alignment.center,
                          ),
                          /*Align(
                            alignment: Alignment.bottomLeft,
                            child: Container(
                              width: getHorizontalSize(
                                251.00,
                              ),
                              margin: getMargin(
                                left: 30,
                                bottom: 30,
                              ),
                              child: Text(
                                "msg_faisons_connaissances".tr,
                                maxLines: null,
                                textAlign: TextAlign.left,
                                style:
                                    AppStyle.txtPoppinsBold30WhiteA700.copyWith(
                                  height: getVerticalSize(
                                    1.00,
                                  ),
                                ),
                              ),
                            ),
                          ),*/
                        ],
                      ),
                    ),
                    Padding(
                      padding: getPadding(
                        left: 26,
                        top: 40,
                      ),
                      child: Row(
                        children: [
                          CustomImageView(
                            svgPath: ImageConstant.imgUser,
                            color: ColorConstant.gray300,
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
                              controller: controller.nomController,
                              hintText: "lbl_nom".tr,
                              margin: getMargin(
                                left: 13,
                                top: 4,
                              ),
                              validator: (value) {
                                if (value!.isEmpty) {
                                  controller.btnController.stop();
                                  return 'msg_nom_requi'.tr;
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
                            svgPath: ImageConstant.imgUser,
                            color: ColorConstant.gray300,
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
                              controller: controller.prenomController,
                              hintText: "lbl_pr_nom".tr,
                              margin: getMargin(
                                left: 13,
                                top: 4,
                              ),
                              validator: (value) {
                                if (value!.isEmpty) {
                                  controller.btnController.stop();
                                  return 'msg_prenom_requi'.tr;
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
                            svgPath: ImageConstant.imgHome,
                            color: ColorConstant.gray300,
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
                              controller: controller.addressController,
                              hintText: "lbl_adresse_residence".tr,
                              margin: getMargin(
                                left: 13,
                                top: 4,
                              ),
                              validator: (value) {
                                if (value!.isEmpty) {
                                  controller.btnController.stop();
                                  return 'msg_adresse_requi'.tr;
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
                            svgPath: ImageConstant.imgCalendar,
                            color: ColorConstant.gray300,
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
                              controller: controller.birthdayController,
                              hintText: 'lbl_anniv'.tr,
                              margin: getMargin(
                                left: 13,
                                top: 4,
                              ),
                              suffix: Icon(
                                Icons.calendar_today,
                                color: ColorConstant.indigo300,
                                size: 20,
                              ),
                              suffixConstraints: BoxConstraints(
                                minWidth: 20,
                                minHeight: 20,
                              ),
                              validator: (value) {
                                if (value!.isEmpty) {
                                  controller.btnController.stop();
                                  return 'msg_date_naissance_requi'.tr;
                                }
                                return null;
                              },
                              onTap: () {
                                _selectDate(context);
                              },
                              readOnly: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: getPadding(
                        left: 30,
                        top: 40,
                      ),
                      child: Row(
                        children: [
                          Text(
                            "lbl".tr,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.left,
                            style: AppStyle.txtMontserratRomanBold18.copyWith(
                              height: getVerticalSize(
                                1.00,
                              ),
                            ),
                          ),
                          Padding(
                            padding: getPadding(
                              bottom: 1,
                            ),
                            child: CustomTextFormField(
                              width: 295,
                              focusNode: FocusNode(),
                              controller: controller.emailController,
                              hintText: "lbl_email".tr,
                              margin: getMargin(
                                left: 13,
                                top: 4,
                              ),
                              validator: (value) {
                                if (value != null && value.isNotEmpty) {
                                  final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                                  if (!emailRegExp.hasMatch(value)) {
                                    controller.btnController.stop();
                                    return 'Veuillez entrer une adresse email valide';
                                  }
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Padding(
                        padding: getPadding(
                          top: 39,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomImageView(
                              svgPath: ImageConstant.imgReferal,
                              color: ColorConstant.gray300,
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
                            CustomTextFormField(
                              width: 295,
                              focusNode: FocusNode(),
                              controller: controller.referalCodeController,
                              hintText: "Code de parrainage (Facultatif)",
                              margin: getMargin(
                                left: 13,
                                top: 4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Padding(
                        padding: getPadding(
                          top: 39,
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
                                margin: getMargin(
                                  left: 13,
                                  top: 4,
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
                      child: Padding(
                        padding: getPadding(
                          top: 39,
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
                                bottom: 16,
                              ),
                            ),
                            Obx(
                              () => CustomTextFormField(
                                width: 295,
                                focusNode: FocusNode(),
                                controller: controller.confPasswordController,
                                hintText: "msg_conf_mot_de_passe".tr,
                                margin: getMargin(
                                  left: 13,
                                ),
                                textInputAction: TextInputAction.done,
                                isObscureText:
                                    !controller.isConfPasswordVisible.value,
                                suffix: InkWell(
                                  radius: 25,
                                  onTap: () {
                                    controller.isConfPasswordVisible.value =
                                        !controller.isConfPasswordVisible.value;
                                  },
                                  child: Icon(
                                    controller.isConfPasswordVisible.value
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                    color: ColorConstant.indigo300,
                                  ),
                                ),
                                validator: (value) {
                                  if (value !=
                                          controller.passwordController.text ||
                                      value!.isEmpty) {
                                    controller.btnController.stop();
                                    return 'msg_confirm_mot_de_passe'.tr;
                                  }
                                  return null;
                                },
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          getPadding(left: 30, right: 29, bottom: 40, top: 50),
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
                                controller.updateIdentity();
                              }
                            },
                            color: ColorConstant.indigo300,
                            borderRadius: 10,
                          ),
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
              )),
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
