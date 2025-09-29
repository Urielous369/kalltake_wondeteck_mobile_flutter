import 'controller/checkout_pay_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/app_bar/custom_app_bar.dart';
import 'package:zpickup_mobile/widgets/custom_bottom_bar.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

class CheckoutPayScreen extends GetWidget<CheckoutPayController> {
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
                      onTap: onTapArrowleft12),
                  centerTitle: true,
                  title: AppbarTitle(
                      text: "lbl_votre_panier".tr,
                      margin: getMargin(top: 65, bottom: 10)),
                  styleType: Style.bgFillIndigo30019),
            ),
            body: Container(
                margin: getMargin(left: 29, top: 14, right: 29),
                decoration: AppDecoration.fillWhiteA700,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                          width: getHorizontalSize(331.00),
                          margin: getMargin(right: 1),
                          padding: getPadding(all: 19),
                          decoration: AppDecoration.outlineBlack900331.copyWith(
                              borderRadius: BorderRadiusStyle.roundedBorder10),
                          child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                    padding: getPadding(top: 2),
                                    child: Text("lbl_d_tails".tr,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.left,
                                        style: AppStyle.txtPoppinsBold16Black900
                                            .copyWith(
                                                height:
                                                    getVerticalSize(1.00)))),
                                Padding(
                                    padding: getPadding(top: 8),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text("lbl_sous_total".tr,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.left,
                                              style: AppStyle
                                                  .txtPoppinsRegular16
                                                  .copyWith(
                                                      height: getVerticalSize(
                                                          1.00))),
                                          Text("lbl_12_500_fcfa".tr,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.left,
                                              style: AppStyle
                                                  .txtPoppinsRegular16
                                                  .copyWith(
                                                      height: getVerticalSize(
                                                          1.00)))
                                        ])),
                                Padding(
                                    padding: getPadding(top: 7),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text("lbl_taxe".tr,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.left,
                                              style: AppStyle
                                                  .txtPoppinsRegular16
                                                  .copyWith(
                                                      height: getVerticalSize(
                                                          1.00))),
                                          Text("lbl_560_fcfa".tr,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.left,
                                              style: AppStyle
                                                  .txtPoppinsRegular16
                                                  .copyWith(
                                                      height: getVerticalSize(
                                                          1.00)))
                                        ])),
                                Padding(
                                    padding: getPadding(top: 7),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text("lbl_livraison".tr,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.left,
                                              style: AppStyle
                                                  .txtPoppinsRegular16
                                                  .copyWith(
                                                      height: getVerticalSize(
                                                          1.00))),
                                          Text("lbl_3460_fcfa".tr,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.left,
                                              style: AppStyle
                                                  .txtPoppinsRegular16
                                                  .copyWith(
                                                      height: getVerticalSize(
                                                          1.00)))
                                        ])),
                                Padding(
                                    padding: getPadding(top: 14),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text("lbl_total".tr,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.left,
                                              style: AppStyle
                                                  .txtPoppinsBold16IndigoA200
                                                  .copyWith(
                                                      height: getVerticalSize(
                                                          1.00))),
                                          Text("lbl_25_000_fcfa".tr,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.left,
                                              style: AppStyle
                                                  .txtPoppinsBold16IndigoA200
                                                  .copyWith(
                                                      height: getVerticalSize(
                                                          1.00)))
                                        ]))
                              ])),
                      Container(
                          height: getVerticalSize(211.00),
                          width: getHorizontalSize(331.00),
                          margin: getMargin(top: 40),
                          child: Stack(alignment: Alignment.center, children: [
                            Align(
                                alignment: Alignment.center,
                                child: Container(
                                    padding: getPadding(
                                        left: 17,
                                        top: 21,
                                        right: 17,
                                        bottom: 21),
                                    decoration: AppDecoration.outlineBlack900331
                                        .copyWith(
                                            borderRadius: BorderRadiusStyle
                                                .roundedBorder10),
                                    child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          CustomImageView(
                                              svgPath: ImageConstant.imgClock,
                                              height: getVerticalSize(16.00),
                                              width: getHorizontalSize(15.00),
                                              margin: getMargin(bottom: 153))
                                        ]))),
                            Align(
                                alignment: Alignment.center,
                                child: Padding(
                                    padding: getPadding(left: 19, right: 22),
                                    child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Text("lbl_livraison".tr,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.left,
                                              style: AppStyle
                                                  .txtPoppinsBold16Black900
                                                  .copyWith(
                                                      height: getVerticalSize(
                                                          1.00))),
                                          Padding(
                                              padding: getPadding(top: 17),
                                              child: Row(children: [
                                                CustomImageView(
                                                    svgPath: ImageConstant
                                                        .imgLightbulbGray500,
                                                    height: getSize(18.00),
                                                    width: getSize(18.00),
                                                    margin:
                                                        getMargin(bottom: 3)),
                                                Padding(
                                                    padding:
                                                        getPadding(left: 17),
                                                    child: Text(
                                                        "msg_123vh_3hq_menontin"
                                                            .tr,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.left,
                                                        style: AppStyle
                                                            .txtPoppinsBold14Black900
                                                            .copyWith(
                                                                height:
                                                                    getVerticalSize(
                                                                        1.00))))
                                              ])),
                                          Padding(
                                              padding: getPadding(top: 17),
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    CustomImageView(
                                                        svgPath: ImageConstant
                                                            .imgMap,
                                                        height: getSize(16.00),
                                                        width: getSize(16.00),
                                                        margin: getMargin(
                                                            top: 1,
                                                            bottom: 68)),
                                                    Container(
                                                        width:
                                                            getHorizontalSize(
                                                                256.00),
                                                        child: Text(
                                                            "msg_menontin_derri_re"
                                                                .tr,
                                                            maxLines: null,
                                                            textAlign:
                                                                TextAlign.left,
                                                            style: AppStyle
                                                                .txtPoppinsRegular14
                                                                .copyWith(
                                                                    height: getVerticalSize(
                                                                        1.00))))
                                                  ]))
                                        ])))
                          ])),
                      CustomButton(
                          height: 54,
                          width: 331,
                          text: "msg_payer_maintenant".tr,
                          margin: getMargin(top: 67))
                    ])),
            bottomNavigationBar:
                CustomBottomBar(onChanged: (BottomBarEnum type) {})));
  }

  onTapArrowleft12() {
    Get.back();
  }
}
