import 'controller/checkout_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/app_bar/custom_app_bar.dart';
import 'package:zpickup_mobile/widgets/custom_bottom_bar.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

class CheckoutScreen extends GetWidget<CheckoutController> {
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
                      onTap: onTapArrowleft9),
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                          width: getHorizontalSize(331.00),
                          padding: getPadding(
                              left: 13, top: 21, right: 13, bottom: 21),
                          decoration: AppDecoration.outlineBlack900331.copyWith(
                              borderRadius: BorderRadiusStyle.roundedBorder10),
                          child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Padding(
                                    padding: getPadding(left: 2),
                                    child: Text("lbl_d_tails".tr,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.left,
                                        style: AppStyle.txtPoppinsBold16Black900
                                            .copyWith(
                                                height:
                                                    getVerticalSize(1.00)))),
                                Padding(
                                    padding: getPadding(left: 2, top: 8),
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
                                    padding: getPadding(left: 2, top: 7),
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
                                    padding: getPadding(left: 2, top: 7),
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
                      Padding(
                          padding: getPadding(top: 60),
                          child: Text("lbl_livraison".tr,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.left,
                              style: AppStyle.txtPoppinsBold16Black900
                                  .copyWith(height: getVerticalSize(1.00)))),
                      Padding(
                          padding: getPadding(left: 2, top: 26),
                          child: Row(children: [
                            CustomImageView(
                                svgPath: ImageConstant.imgLightbulbGray500,
                                height: getSize(18.00),
                                width: getSize(18.00),
                                margin: getMargin(bottom: 2)),
                            Padding(
                                padding: getPadding(left: 17),
                                child: Text("lbl_choisir_le_lieu".tr,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.left,
                                    style: AppStyle.txtPoppinsRegular14
                                        .copyWith(
                                            height: getVerticalSize(1.00))))
                          ])),
                      Align(
                          alignment: Alignment.centerRight,
                          child: Container(
                              height: getVerticalSize(1.00),
                              width: getHorizontalSize(295.00),
                              margin: getMargin(top: 15),
                              decoration: BoxDecoration(
                                  color: ColorConstant.indigo3007f))),
                      Padding(
                          padding: getPadding(left: 2, top: 41),
                          child: Row(children: [
                            CustomImageView(
                                svgPath: ImageConstant.imgMap,
                                height: getSize(16.00),
                                width: getSize(16.00),
                                margin: getMargin(top: 1, bottom: 3)),
                            Padding(
                                padding: getPadding(left: 17),
                                child: Text("msg_d_crire_l_indication".tr,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.left,
                                    style: AppStyle.txtPoppinsRegular14
                                        .copyWith(
                                            height: getVerticalSize(1.00))))
                          ])),
                      Align(
                          alignment: Alignment.centerRight,
                          child: Container(
                              height: getVerticalSize(1.00),
                              width: getHorizontalSize(295.00),
                              margin: getMargin(top: 94, right: 2),
                              decoration: BoxDecoration(
                                  color: ColorConstant.indigo3007f))),
                      CustomButton(
                          height: 54,
                          width: 331,
                          text: "lbl_suivant".tr,
                          margin: getMargin(left: 1, top: 48))
                    ])),
            bottomNavigationBar:
                CustomBottomBar(onChanged: (BottomBarEnum type) {})));
  }

  onTapArrowleft9() {
    Get.back();
  }
}
