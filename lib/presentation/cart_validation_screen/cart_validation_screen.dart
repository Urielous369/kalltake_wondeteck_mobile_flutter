import '../cart_validation_screen/widgets/listmacbookprolap_item_widget.dart';
import 'controller/cart_validation_controller.dart';
import 'models/listmacbookprolap_item_model.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/app_bar/custom_app_bar.dart';
import 'package:zpickup_mobile/widgets/custom_bottom_bar.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

class CartValidationScreen extends GetWidget<CartValidationController> {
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
                      onTap: onTapArrowleft8),
                  centerTitle: true,
                  title: AppbarTitle(
                      text: "lbl_votre_panier".tr,
                      margin: getMargin(top: 65, bottom: 10)),
                  styleType: Style.bgFillIndigo30019),
            ),
            body: SizedBox(
                width: size.width,
                child: SingleChildScrollView(
                    child: Container(
                        width: size.width,
                        margin: getMargin(top: 14),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Padding(
                                  padding: getPadding(left: 29, right: 30),
                                  child: Obx(() => ListView.separated(
                                      physics: NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      separatorBuilder: (context, index) {
                                        return SizedBox(
                                            height: getVerticalSize(18.00));
                                      },
                                      itemCount: controller
                                          .cartValidationModelObj
                                          .value
                                          .listmacbookprolapItemList
                                          .length,
                                      itemBuilder: (context, index) {
                                        ListmacbookprolapItemModel model =
                                            controller
                                                    .cartValidationModelObj
                                                    .value
                                                    .listmacbookprolapItemList[
                                                index];
                                        return ListmacbookprolapItemWidget(
                                            model);
                                      }))),
                              Container(
                                  width: size.width,
                                  margin: getMargin(top: 36),
                                  padding: getPadding(
                                      left: 28, top: 30, right: 28, bottom: 30),
                                  decoration: AppDecoration.fillWhiteA700
                                      .copyWith(
                                          borderRadius: BorderRadiusStyle
                                              .customBorderTL10),
                                  child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Padding(
                                            padding: getPadding(left: 1),
                                            child: Text("lbl_d_tails".tr,
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.left,
                                                style: AppStyle
                                                    .txtPoppinsBold16Black900
                                                    .copyWith(
                                                        height: getVerticalSize(
                                                            1.00)))),
                                        Padding(
                                            padding:
                                                getPadding(left: 1, top: 8),
                                            child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text("lbl_sous_total".tr,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      textAlign: TextAlign.left,
                                                      style: AppStyle
                                                          .txtPoppinsRegular16
                                                          .copyWith(
                                                              height:
                                                                  getVerticalSize(
                                                                      1.00))),
                                                  Text("lbl_12_500_fcfa".tr,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      textAlign: TextAlign.left,
                                                      style: AppStyle
                                                          .txtPoppinsRegular16
                                                          .copyWith(
                                                              height:
                                                                  getVerticalSize(
                                                                      1.00)))
                                                ])),
                                        Padding(
                                            padding:
                                                getPadding(left: 1, top: 7),
                                            child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text("lbl_taxe".tr,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      textAlign: TextAlign.left,
                                                      style: AppStyle
                                                          .txtPoppinsRegular16
                                                          .copyWith(
                                                              height:
                                                                  getVerticalSize(
                                                                      1.00))),
                                                  Text("lbl_560_fcfa".tr,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      textAlign: TextAlign.left,
                                                      style: AppStyle
                                                          .txtPoppinsRegular16
                                                          .copyWith(
                                                              height:
                                                                  getVerticalSize(
                                                                      1.00)))
                                                ])),
                                        Padding(
                                            padding:
                                                getPadding(left: 1, top: 7),
                                            child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text("lbl_total".tr,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      textAlign: TextAlign.left,
                                                      style: AppStyle
                                                          .txtPoppinsBold16IndigoA200
                                                          .copyWith(
                                                              height:
                                                                  getVerticalSize(
                                                                      1.00))),
                                                  Text("lbl_25_000_fcfa".tr,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      textAlign: TextAlign.left,
                                                      style: AppStyle
                                                          .txtPoppinsBold16IndigoA200
                                                          .copyWith(
                                                              height:
                                                                  getVerticalSize(
                                                                      1.00)))
                                                ])),
                                        CustomButton(
                                            height: 54,
                                            width: 331,
                                            text: "lbl_suivant".tr,
                                            margin: getMargin(
                                                left: 2, top: 25, bottom: 71))
                                      ]))
                            ])))),
            bottomNavigationBar:
                CustomBottomBar(onChanged: (BottomBarEnum type) {})));
  }

  onTapArrowleft8() {
    Get.back();
  }
}
