import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/app_bar/custom_app_bar.dart';
import 'package:zpickup_mobile/widgets/custom_bottom_bar.dart';
import './controller/menu_controller.dart' as mc;

class MenuScreen extends GetWidget<mc.MenuController> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            backgroundColor: ColorConstant.whiteA700,
            appBar: PreferredSize(
              preferredSize: Size(
                getHorizontalSize(MediaQuery.of(context).size.width),
                getVerticalSize(
                  56.00,
                ),
              ),
              child: CustomAppBar(
                  height: getVerticalSize(56.00),
                  leadingWidth: 47,
                  leading: AppbarImage(
                      height: getVerticalSize(12.00),
                      width: getHorizontalSize(18.00),
                      svgPath: ImageConstant.imgArrowleft,
                      margin: getMargin(left: 29, top: 21, bottom: 22),
                      onTap: onTapArrowleft18),
                  centerTitle: true,
                  title: AppbarTitle(text: "lbl_menu".tr)),
            ),
            body: Container(
                width: size.width,
                padding: getPadding(left: 29, top: 28, right: 29, bottom: 28),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                          padding: getPadding(left: 22, right: 11),
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("lbl_faqs".tr,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.left,
                                    style: AppStyle.txtPoppinsMedium14Black900
                                        .copyWith(
                                            height: getVerticalSize(1.00))),
                                CustomImageView(
                                    svgPath: ImageConstant.imgArrowright,
                                    height: getVerticalSize(14.00),
                                    width: getHorizontalSize(7.00),
                                    margin: getMargin(top: 2, bottom: 4))
                              ])),
                      Container(
                          height: getVerticalSize(1.00),
                          width: getHorizontalSize(332.00),
                          margin: getMargin(top: 22),
                          decoration:
                              BoxDecoration(color: ColorConstant.indigo3004c)),
                      Padding(
                          padding: getPadding(left: 22, top: 28, right: 11),
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("msg_termes_conditions".tr,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.left,
                                    style: AppStyle.txtPoppinsMedium14Black900
                                        .copyWith(
                                            height: getVerticalSize(1.00))),
                                CustomImageView(
                                    svgPath: ImageConstant.imgArrowright,
                                    height: getVerticalSize(14.00),
                                    width: getHorizontalSize(7.00),
                                    margin: getMargin(top: 3, bottom: 3))
                              ])),
                      Container(
                          height: getVerticalSize(1.00),
                          width: getHorizontalSize(332.00),
                          margin: getMargin(top: 26),
                          decoration:
                              BoxDecoration(color: ColorConstant.indigo3004c)),
                      Padding(
                          padding: getPadding(left: 22, top: 29, right: 11),
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("msg_politique_de_confidentialit".tr,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.left,
                                    style: AppStyle.txtPoppinsMedium14Black900
                                        .copyWith(
                                            height: getVerticalSize(1.00))),
                                CustomImageView(
                                    svgPath: ImageConstant.imgArrowright,
                                    height: getVerticalSize(14.00),
                                    width: getHorizontalSize(7.00),
                                    margin: getMargin(top: 2, bottom: 4))
                              ])),
                      Container(
                          height: getVerticalSize(1.00),
                          width: getHorizontalSize(332.00),
                          margin: getMargin(top: 25),
                          decoration:
                              BoxDecoration(color: ColorConstant.indigo3004c)),
                      Padding(
                          padding: getPadding(left: 22, top: 28, right: 11),
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("lbl_chat".tr,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.left,
                                    style: AppStyle.txtPoppinsMedium14Black900
                                        .copyWith(
                                            height: getVerticalSize(1.00))),
                                CustomImageView(
                                    svgPath: ImageConstant.imgArrowright,
                                    height: getVerticalSize(14.00),
                                    width: getHorizontalSize(7.00),
                                    margin: getMargin(top: 3, bottom: 3))
                              ])),
                      Container(
                          height: getVerticalSize(1.00),
                          width: getHorizontalSize(332.00),
                          margin: getMargin(top: 26, bottom: 5),
                          decoration:
                              BoxDecoration(color: ColorConstant.indigo3004c))
                    ])),
            bottomNavigationBar:
                CustomBottomBar(onChanged: (BottomBarEnum type) {})));
  }

  onTapArrowleft18() {
    Get.back();
  }
}
