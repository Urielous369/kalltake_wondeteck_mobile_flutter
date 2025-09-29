import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/zems/devenir_zem_acceuil_screen/controller/devenir_zem_accueil_controller.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

class BecomeZemWelcome extends GetWidget<BecomeZemWelcomeController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstant.whiteA700,
      body: SingleChildScrollView(
        child: Container(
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
                      svgPath: ImageConstant.imgUndrawmyLocationrer52x,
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
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Text(
                  "title_changement_compte".tr,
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
                padding: const EdgeInsets.all(18.0),
                child: Text(
                  "msg_text_desire_devenir_zem".tr,
                  overflow: TextOverflow.clip,
                  textAlign: TextAlign.left,
                  style: AppStyle.txtPoppinsRegular16.copyWith(
                    height: getVerticalSize(
                      2.00,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 18.0, right: 18.0, top: 3, bottom: 3),
                child: Text(
                  "msg_text_desire_devenir_zem2".tr,
                  overflow: TextOverflow.clip,
                  textAlign: TextAlign.left,
                  style: AppStyle.txtPoppinsRegular16.copyWith(
                      height: getVerticalSize(
                        2.00,
                      ),
                      color: ColorConstant.orange600,
                      fontWeight: FontWeight.bold),
                ),
              ),
              CustomButton(
                height: 54,
                width: 331,
                text: "lbl_continuer".tr,
                margin: getMargin(
                  top: 5,
                ),
                alignment: Alignment.center,
                onTap: () {
                  Get.toNamed(AppRoutes.becomeZemScreen,
                      arguments: [controller.type_account.value]);
                },
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 18.0, right: 18.0, top: 10, bottom: 3),
                child: Text(
                  "msg_text_desire_devenir_zem3".tr,
                  overflow: TextOverflow.clip,
                  textAlign: TextAlign.left,
                  style: AppStyle.txtPoppinsRegular16.copyWith(
                      height: getVerticalSize(
                        2.00,
                      ),
                      color: ColorConstant.orange600,
                      fontWeight: FontWeight.bold),
                ),
              ),
              CustomButton(
                height: 54,
                width: 331,
                text: "tlt_create_temp_account".tr,
                margin: getMargin(
                  top: 5,
                ),
                alignment: Alignment.center,
                onTap: () {
                  showMaterialModalBottomSheet(
                    context: context,
                    builder: (context) => Container(
                      padding: getPadding(
                        left: 29,
                        top: 27,
                        right: 29,
                        bottom: 27,
                      ),
                      decoration: AppDecoration.fillGray100.copyWith(
                        borderRadius: BorderRadiusStyle.roundedBorder10,
                      ),
                      height: size.height * 0.32,
                      child: Column(
                        children: [
                          Text('lbl_create_temp_account'.tr,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.left,
                              style: AppStyle.txtPoppinsBold14Red400.copyWith(
                                  height: getVerticalSize(1.00), fontSize: 18)),
                          SizedBox(
                            height: 20,
                          ),
                          Text(
                            'lbl_45_days_question'.tr,
                            overflow: TextOverflow.clip,
                            textAlign: TextAlign.center,
                            style: AppStyle.txtPoppinsRegular30.copyWith(
                                height: getVerticalSize(2.00), fontSize: 14),
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                CustomButton(
                                  height: 54,
                                  width: size.width * 0.35,
                                  text: "no".tr,
                                  margin: getMargin(
                                    top: 26,
                                    bottom: 5,
                                  ),
                                  variant: ButtonVariant.OutlineBlueGrey800,
                                  fontStyle: ButtonFontStyle.PoppinsBold16White,
                                  alignment: Alignment.center,
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                ),
                                Obx(
                                  () => CustomButton(
                                    height: 54,
                                    width: size.width * 0.35,
                                    text: controller.isLoading.value
                                        ? "lbl_please_wait".tr
                                        : "yes".tr,
                                    margin: getMargin(
                                      top: 26,
                                      bottom: 5,
                                    ),
                                    variant: controller.isLoading.value
                                        ? ButtonVariant.DisabledButton
                                        : ButtonVariant.OutlineIndigo300,
                                    fontStyle: controller.isLoading.value
                                        ? ButtonFontStyle.PoppinsBold16Grey
                                        : ButtonFontStyle
                                            .PoppinsBold16Indigo300,
                                    alignment: Alignment.center,
                                    isDisabled: controller.isLoading.value,
                                    onTap: () async {
                                      if (!controller.isLoading.value) {
                                        await controller.createTemporaryZem();
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
