import 'controller/cart_take_position_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/app_bar/custom_app_bar.dart';
import 'package:zpickup_mobile/widgets/custom_bottom_bar.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

class CartTakePositionScreen extends GetWidget<CartTakePositionController> {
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
                      onTap: onTapArrowleft10),
                  centerTitle: true,
                  title: AppbarTitle(
                      text: "lbl_choisir_le_lieu".tr,
                      margin: getMargin(top: 63, bottom: 12)),
                  styleType: Style.bgFillIndigo30019),
            ),
            body: SizedBox(
                width: size.width,
                child: SingleChildScrollView(
                    child: Container(
                        width: size.width,
                        margin: getMargin(top: 13, bottom: 5),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                  height: getVerticalSize(477.00),
                                  width: size.width,
                                  child: Stack(
                                      alignment: Alignment.bottomRight,
                                      children: [
                                        CustomImageView(
                                            imagePath: ImageConstant
                                                .imgScreenshot20221121123029,
                                            height: getVerticalSize(477.00),
                                            width: getHorizontalSize(390.00),
                                            alignment: Alignment.center),
                                        CustomImageView(
                                            imagePath:
                                                ImageConstant.imgMapsmarkers,
                                            height: getVerticalSize(43.00),
                                            width: getHorizontalSize(27.00),
                                            alignment: Alignment.bottomRight,
                                            margin: getMargin(
                                                right: 157, bottom: 174))
                                      ])),
                              Align(
                                  alignment: Alignment.centerLeft,
                                  child: Padding(
                                      padding: getPadding(left: 29, top: 26),
                                      child: Text("msg_ou_livrer_le_colis".tr,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.left,
                                          style: AppStyle
                                              .txtPoppinsBold16Black900
                                              .copyWith(
                                                  height:
                                                      getVerticalSize(1.00))))),
                              Container(
                                  margin:
                                      getMargin(left: 28, top: 16, right: 29),
                                  padding: getPadding(
                                      left: 15, top: 9, right: 15, bottom: 9),
                                  decoration: AppDecoration.outlineBlack900331
                                      .copyWith(
                                          borderRadius: BorderRadiusStyle
                                              .roundedBorder10),
                                  child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Text("msg_123vh_3hq_menontin".tr,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.left,
                                                  style: AppStyle
                                                      .txtPoppinsBold14Black900
                                                      .copyWith(
                                                          height:
                                                              getVerticalSize(
                                                                  1.00))),
                                              Text("lbl_cotonou_b_nin".tr,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.left,
                                                  style: AppStyle
                                                      .txtPoppinsRegular12Black900
                                                      .copyWith(
                                                          height:
                                                              getVerticalSize(
                                                                  1.00)))
                                            ]),
                                        Padding(
                                            padding:
                                                getPadding(top: 8, bottom: 8),
                                            child: Text("lbl_2450_fcfa".tr,
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.left,
                                                style: AppStyle
                                                    .txtPoppinsBold14Indigo300
                                                    .copyWith(
                                                        height: getVerticalSize(
                                                            1.00))))
                                      ])),
                              CustomButton(
                                  height: 54,
                                  width: 331,
                                  text: "msg_confirmer_le_lieu".tr,
                                  margin: getMargin(top: 29))
                            ])))),
            bottomNavigationBar:
                CustomBottomBar(onChanged: (BottomBarEnum type) {})));
  }

  onTapArrowleft10() {
    Get.back();
  }
}
