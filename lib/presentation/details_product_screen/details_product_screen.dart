import 'package:zpickup_mobile/data/functions/Functions.dart';

import 'controller/details_product_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/app_bar/custom_app_bar.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

class DetailsProductScreen extends GetWidget<DetailsProductController> {
  // DetailsProductScreen(this.product);
  // dynamic product;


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
                text: "lbl_d_tails_produit".tr,
                margin: getMargin(top: 65, bottom: 10)),
            styleType: Style.bgFillIndigo30019),
      ),
      body: SizedBox(
          width: size.width,
          child: Stack(
            children: [
              Container(
                width: size.width,
                height: size.height,
                color: ColorConstant.indigo30019,
              ),
              SingleChildScrollView(
                  child: Obx(() => Padding(
                      padding:
                          getPadding(left: 28, top: 13, right: 28, bottom: 5),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.only(top: 10, bottom: 10),
                              height: getVerticalSize(278.00),
                              width: getHorizontalSize(333.00),
                              decoration: BoxDecoration(
                                  color: ColorConstant.whiteA700,
                                  borderRadius: BorderRadius.circular(
                                      getHorizontalSize(10.00)),
                                  boxShadow: [
                                    BoxShadow(
                                        color: ColorConstant.black90033,
                                        spreadRadius: getHorizontalSize(2.00),
                                        blurRadius: getHorizontalSize(2.00),
                                        offset: Offset(0, 11))
                                  ]),
                              child: CustomImageView(
                                url: originUrl +
                                    controller.product["image_cropped"],
                                fit: BoxFit.contain,
                              ),
                            ),
/*
                            SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: IntrinsicWidth(
                                    child: Container(
                                        decoration: AppDecoration.outlineBlack900331
                                            .copyWith(
                                            borderRadius: BorderRadiusStyle
                                                .roundedBorder10),
                                        child: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.center,
                                            children: [
                                              Container(
                                                  height: getVerticalSize(278.00),
                                                  width: getHorizontalSize(333.00),
                                                  decoration: BoxDecoration(
                                                      color:
                                                      ColorConstant.whiteA700,
                                                      borderRadius:
                                                      BorderRadius.circular(
                                                          getHorizontalSize(
                                                              10.00)),
                                                      boxShadow: [
                                                        BoxShadow(
                                                            color: ColorConstant
                                                                .black90033,
                                                            spreadRadius:
                                                            getHorizontalSize(
                                                                2.00),
                                                            blurRadius:
                                                            getHorizontalSize(
                                                                2.00),
                                                            offset: Offset(0, 11))
                                                      ])),
                                              Spacer(flex: 50),
                                              CustomImageView(
                                                  url: originUrl +
                                                      Get.parameters[
                                                      "imageCropped"]!,
                                                  height: getSize(250.00),
                                                  width: getSize(250.00),
                                                  margin: getMargin(
                                                      top: 14, bottom: 14)),
                                              Spacer(flex: 49),
                                              Container(
                                                  height: getVerticalSize(278.00),
                                                  width: getHorizontalSize(333.00),
                                                  decoration: BoxDecoration(
                                                      color:
                                                      ColorConstant.whiteA700,
                                                      borderRadius:
                                                      BorderRadius.circular(
                                                          getHorizontalSize(
                                                              10.00)),
                                                      boxShadow: [
                                                        BoxShadow(
                                                            color: ColorConstant
                                                                .black90033,
                                                            spreadRadius:
                                                            getHorizontalSize(
                                                                2.00),
                                                            blurRadius:
                                                            getHorizontalSize(
                                                                2.00),
                                                            offset: Offset(0, 11))
                                                      ]))
                                            ])))),
*/
                            CustomButton(
                              height: 37,
                              width: 135,
                              text: controller.product["category"]["name"],
                              margin: getMargin(top: 35),
                              variant: ButtonVariant.OutlineBlack90011,
                              shape: ButtonShape.RoundedBorder6,
                              padding: ButtonPadding.PaddingT8,
                              fontStyle: ButtonFontStyle.PoppinsSemiBold12,
                              /*prefixWidget: Container(
                                        margin: getMargin(right: 10),
                                        child: CustomImageView(
                                            svgPath: ImageConstant
                                                .imgIconPhoneDesktop))*/
                            ),
                            Padding(
                                padding: getPadding(top: 16),
                                child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(controller.product["name"],
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.left,
                                          style: AppStyle.txtPoppinsRegular24
                                              .copyWith(
                                                  height:
                                                      getVerticalSize(1.00))),
                                      Obx(() =>
                                        CustomImageView(
                                            svgPath: controller.favoritesProductsIds.contains(controller.product[productId]) ? ImageConstant.imgLightbulb : ImageConstant.imgFavoriteGray500,
                                            height: getVerticalSize(23.00),
                                            width: getHorizontalSize(26.00),
                                            margin: getMargin(top: 3, bottom: 8),
                                          onTap: () {
                                            addOrRemoveFavoriteProducts(
                                                productId: controller.product[productId]);
                                          },
                                        ),

                                      )
                                    ])),
                            Padding(
                                padding: getPadding(top: 1),
                                child: Text(
                                    moneyFormat(
                                        controller.product["price"].toString())+
                                        " " +
                                        "currency".tr,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.left,
                                    style: AppStyle.txtPoppinsBold22.copyWith(
                                        height: getVerticalSize(1.00)))),
                            Padding(
                                padding: getPadding(top: 14),
                                child: Row(children: [
                                  CustomImageView(
                                      url: originUrl +
                                          controller.product["merchant"]
                                              ["logo"],
                                      height: getSize(42.00),
                                      width: getSize(42.00),
                                      fit: BoxFit.cover,
                                      radius: BorderRadius.circular(
                                          getHorizontalSize(21.00))),
                                  Padding(
                                      padding: getPadding(
                                          left: 14, top: 4, bottom: 3),
                                      child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Text(
                                                controller.product["merchant"]
                                                    ["name"],
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.left,
                                                style: AppStyle
                                                    .txtPoppinsBold12Black900
                                                    .copyWith(
                                                        height: getVerticalSize(
                                                            1.00))),
                                            Padding(
                                                padding: getPadding(top: 6),
                                                child: Text(
                                                    controller
                                                            .product["merchant"]
                                                        ["sector"]["name"],
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    textAlign: TextAlign.left,
                                                    style: AppStyle
                                                        .txtPoppinsRegular10
                                                        .copyWith(
                                                            height:
                                                                getVerticalSize(
                                                                    1.00))))
                                          ]))
                                ])),
                            Padding(
                                padding: getPadding(left: 1, top: 18),
                                child: Text("lbl_informations".tr,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.left,
                                    style: AppStyle.txtPoppinsBold16Black900
                                        .copyWith(
                                            height: getVerticalSize(1.00)))),
                            Container(
                                width: getHorizontalSize(327.00),
                                margin: getMargin(top: 8),
                                child: Text(
                                    controller.product["merchant"]["sector"]
                                        ["description"],
                                    maxLines: null,
                                    textAlign: TextAlign.left,
                                    style: AppStyle.txtPoppinsLight12Black900
                                        .copyWith(
                                            height: getVerticalSize(1.00)))),
                            Padding(
                                padding: getPadding(left: 1, top: 32),
                                child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                          padding: getPadding(
                                              left: 8,
                                              top: 12,
                                              right: 8,
                                              bottom: 14),
                                          decoration: AppDecoration
                                              .outlineBlack900331
                                              .copyWith(
                                                  borderRadius:
                                                      BorderRadiusStyle
                                                          .roundedBorder10),
                                          child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Container(
                                                    height:
                                                        getVerticalSize(24.00),
                                                    width: getHorizontalSize(
                                                        23.00),
                                                    child: Stack(
                                                        alignment: Alignment
                                                            .centerRight,
                                                        children: [
                                                          Align(
                                                              alignment:
                                                                  Alignment
                                                                      .topCenter,
                                                              child: Container(
                                                                  height:
                                                                      getSize(
                                                                          23.00),
                                                                  width: getSize(
                                                                      23.00),
                                                                  decoration: BoxDecoration(
                                                                      color: ColorConstant
                                                                          .deepOrange100,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              getHorizontalSize(11.00))))),
                                                          InkWell(
                                                            onTap: () {
                                                              if (controller
                                                                      .quantity
                                                                      .value >
                                                                  1)
                                                                controller
                                                                    .quantity
                                                                    .value--;
                                                            },
                                                            child: Align(
                                                                alignment: Alignment
                                                                    .centerRight,
                                                                child: Padding(
                                                                    padding: getPadding(
                                                                        right:
                                                                            6),
                                                                    child: Text(
                                                                        "lbl3"
                                                                            .tr,
                                                                        overflow:
                                                                            TextOverflow
                                                                                .ellipsis,
                                                                        textAlign:
                                                                            TextAlign
                                                                                .left,
                                                                        style: AppStyle
                                                                            .txtPoppinsBold16
                                                                            .copyWith(height: getVerticalSize(1.00))))),
                                                          )
                                                        ])),
                                                Padding(
                                                    padding:
                                                        getPadding(left: 21),
                                                    child: Obx(
                                                      () => Text(
                                                          controller
                                                              .quantity.value
                                                              .toString(),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          textAlign:
                                                              TextAlign.left,
                                                          style: AppStyle
                                                              .txtPoppinsMedium16
                                                              .copyWith(
                                                                  height:
                                                                      getVerticalSize(
                                                                          1.00))),
                                                    )),
                                                Container(
                                                    height:
                                                        getVerticalSize(24.00),
                                                    width: getHorizontalSize(
                                                        23.00),
                                                    margin: getMargin(left: 20),
                                                    child: Stack(
                                                        alignment:
                                                            Alignment.center,
                                                        children: [
                                                          Align(
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              child: Container(
                                                                  height:
                                                                      getSize(
                                                                          23.00),
                                                                  width: getSize(
                                                                      23.00),
                                                                  decoration: BoxDecoration(
                                                                      color: ColorConstant
                                                                          .deepOrange100,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              getHorizontalSize(11.00))))),
                                                          InkWell(
                                                            onTap: () {
                                                              controller
                                                                  .quantity
                                                                  .value++;
                                                            },
                                                            child: Align(
                                                                alignment:
                                                                    Alignment
                                                                        .center,
                                                                child: Text(
                                                                    "lbl2".tr,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                    textAlign:
                                                                        TextAlign
                                                                            .left,
                                                                    style: AppStyle
                                                                        .txtPoppinsBold16
                                                                        .copyWith(
                                                                            height:
                                                                                getVerticalSize(1.00)))),
                                                          )
                                                        ]))
                                              ])),
                                      CustomButton(
                                        height: 60,
                                        width: 207,
                                        text: "msg_ajouter_au_panier".tr,
                                        onTap: () {
                                          controller.addProductToBasket(
                                              productIdd:
                                                  controller.product["_id"],
                                              quantity:
                                                  controller.quantity.value);
                                        },
                                      )
                                    ]))
                          ]))))
            ],
          )),
    ));
  }

  onTapArrowleft6() {
    Get.back();
  }
}
