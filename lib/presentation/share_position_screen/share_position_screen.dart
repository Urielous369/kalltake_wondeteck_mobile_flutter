import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';

import '../../widgets/app_bar/appbar_image.dart';
import '../../widgets/app_bar/appbar_title.dart';
import '../share_position_two_bottomsheet/share_position_two_bottomsheet.dart';
import 'controller/share_position_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/custom_app_bar.dart';

class SharePositionScreen extends GetWidget<SharePositionController> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            backgroundColor: ColorConstant.whiteA700,
            appBar: PreferredSize(
              preferredSize: Size(
                getHorizontalSize(MediaQuery.of(context).size.width),
                getVerticalSize(
                  100.00,
                ),
              ),
              child: CustomAppBar(
                  height: getVerticalSize(100.00),
                  leadingWidth: 47,
                  leading: AppbarImage(
                      height: getVerticalSize(12.00),
                      width: getHorizontalSize(18.00),
                      svgPath: ImageConstant.imgArrowleft,
                      margin: getMargin(left: 29, top: 70, bottom: 18),
                      onTap: onTapArrowleft6),
                  centerTitle: true,
                  title: AppbarTitle(
                      text: "lbl_mes_positions".tr,
                      margin: getMargin(top: 65, bottom: 10)),
                  styleType: Style.bgFillIndigo30019),
            ),
            body: Stack(
              children: [
                Container(
                  width: size.width,
                  height: size.height,
                  color: ColorConstant.indigo30019,
                ),
                SingleChildScrollView(
                  child: Container(
                      width: size.width,
                      padding:
                      getPadding(left: 28, top: 30, right: 28, bottom: 30),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                                padding: getPadding(left: 1, top: 5),
                                child: Text("msg_partager_avec_moi".tr,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.left,
                                    style: AppStyle.txtPoppinsBold16Black)),
                            Obx(() => controller.loading_share_tos.value
                                ? Container(
                                width: size.width,
                                margin: getMargin(top: 10, bottom: 10),
                                child: Row(
                                  children: [
                                    CircularProgressIndicator(
                                      color: ColorConstant.indigo300,
                                    ),
                                    SizedBox(
                                      width: getSize(15),
                                    ),
                                    Container(
                                        child: Text("loading".tr,
                                            maxLines: null,
                                            textAlign: TextAlign.left,
                                            style: AppStyle
                                                .txtMontserratRomanRegular14
                                                .copyWith(
                                                height: getVerticalSize(
                                                    2.00))))
                                  ],
                                ))
                                : Column(
                              children: [...controller.share_tos.value],
                            )),
                            Padding(
                                padding: getPadding(left: 1, top: 62),
                                child: Text("msg_j_ai_partag_avec".tr,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.left,
                                    style: AppStyle.txtPoppinsBold16Black)),
                            Obx(() => controller.loading_share_froms.value
                                ? Container(
                                width: size.width,
                                margin: getMargin(top: 10, bottom: 10),
                                child: Row(
                                  children: [
                                    CircularProgressIndicator(
                                      color: ColorConstant.indigo300,
                                    ),
                                    SizedBox(
                                      width: getSize(15),
                                    ),
                                    Container(
                                        child: Text("loading".tr,
                                            maxLines: null,
                                            textAlign: TextAlign.left,
                                            style: AppStyle
                                                .txtMontserratRomanRegular14
                                                .copyWith(
                                                height: getVerticalSize(
                                                    2.00))))
                                  ],
                                ))
                                : Column(
                              children: [...controller.share_froms.value],
                            )),
                          ])),
                )
              ],
            ),
            bottomNavigationBar: Container(
              color: ColorConstant.indigo30019,
              child: Padding(
                  padding: getPadding(left: 30, right: 29, bottom: 40),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoundedLoadingButton(
                              width: size.width * 0.8,
                              height: getSize(50),
                              child: Text("lbl_share_position".tr,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Poppins")),
                              controller: controller.btnController,
                              onPressed: () {
                                  bottomSheetShare(context);
                                  controller.btnController.stop();
                              },
                              color: ColorConstant.indigo300,
                              borderRadius: 10,
                            ),
                          ],
                        )
                      ])),
            )));
  }

  onTapArrowleft6() {
    Get.back();
  }

  bottomSheetShare(context) {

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
          child: SharePositionTwoBottomsheet(),
        ));
  }
}
