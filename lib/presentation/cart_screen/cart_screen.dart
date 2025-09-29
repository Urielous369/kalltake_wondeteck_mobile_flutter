import 'dart:async';
import 'dart:convert';
import 'dart:core';

import 'package:drop_down_list/drop_down_list.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/cart_screen/widgets/product_on_cart_item.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:zpickup_mobile/widgets/custom_datetime_field.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_form_field.dart';
import 'controller/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/app_bar/custom_app_bar.dart';


class CartScreen extends StatelessWidget {
  CartController controller = Get.put(CartController());

  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(6.371274272084531, 2.3920554778066268),
    zoom: 14.4746,
  );

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    controller.getAllProductOnBasketByIds();
    return SafeArea(
        child: Scaffold(
      backgroundColor: ColorConstant.whiteA700,
      body: Obx(() => getViewFromStep(controller.step.value, context)),
    ));
  }

  onTapArrowleft7() {
    switch (controller.step.value) {
      case "choose_location":
        controller.step.value = "with_products";
        break;

      case "pay_now":
        controller.step.value = "choose_location";
        break;
    }
  }

  getViewFromStep(step, context) {
    switch (step) {
      case "loading":
        return SizedBox(
          width: size.width,
          child: Stack(
            children: [
              Container(
                width: size.width,
                height: size.height,
                color: ColorConstant.indigo30019,
              ),
              Container(
                  width: size.width,
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                            width: size.width,
                            height: getVerticalSize(250.00),
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  CustomAppBar(
                                    height: getVerticalSize(80.00),
                                    leadingWidth: 0,
                                    leading: AppbarImage(
                                        height: getVerticalSize(12.00),
                                        width: getHorizontalSize(18.00),
                                        svgPath: ImageConstant.imgArrowleft,
                                        margin: getMargin(
                                            left: 29, top: 18, bottom: 18),
                                        onTap: onTapArrowleft7),
                                    centerTitle: true,
                                    title: AppbarTitle(
                                        text: "lbl_votre_panier".tr,
                                        margin: getMargin(top: 10, bottom: 10)),
                                  )
                                ])),
                        Container(
                            width: getHorizontalSize(284.00),
                            margin: getMargin(
                                left: 53, top: 120, right: 53, bottom: 5),
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  CircularProgressIndicator(
                                    color: ColorConstant.indigo300,
                                  ),
                                  SizedBox(
                                    height: getSize(25),
                                  ),
                                  Container(
                                      width: getHorizontalSize(230.00),
                                      child: Text("loading".tr,
                                          maxLines: null,
                                          textAlign: TextAlign.center,
                                          style: AppStyle
                                              .txtMontserratRomanRegular14
                                              .copyWith(
                                                  height:
                                                      getVerticalSize(2.00)))),
                                ]))
                      ]))
            ],
          ),
        );
      case "empty":
        return Container(
            width: size.width,
            child:
                Column(mainAxisAlignment: MainAxisAlignment.start, children: [
              Container(
                  width: size.width,
                  height: getVerticalSize(250.00),
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(ImageConstant.imgGroup8),
                          fit: BoxFit.cover)),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CustomAppBar(
                          height: getVerticalSize(80.00),
                          leadingWidth: 0,
                          leading: AppbarImage(
                              height: getVerticalSize(12.00),
                              width: getHorizontalSize(18.00),
                              svgPath: ImageConstant.imgArrowleft,
                              margin: getMargin(left: 29, top: 18, bottom: 18),
                              onTap: onTapArrowleft7),
                          centerTitle: true,
                          title: AppbarTitle(
                              text: "lbl_votre_panier".tr,
                              margin: getMargin(top: 10, bottom: 10)),
                        )
                      ])),
              Container(
                  width: getHorizontalSize(284.00),
                  margin: getMargin(left: 53, top: 120, right: 53, bottom: 5),
                  decoration: AppDecoration.fillWhiteA700,
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                            width: getHorizontalSize(222.00),
                            child: Text("msg_oups_aucun_produit".tr,
                                maxLines: null,
                                textAlign: TextAlign.center,
                                style: AppStyle.txtPoppinsBold30
                                    .copyWith(height: getVerticalSize(2.00)))),
                        Container(
                            width: getHorizontalSize(284.00),
                            margin: getMargin(top: 16),
                            child: Text("msg_veuillez_ajouter".tr,
                                maxLines: null,
                                textAlign: TextAlign.center,
                                style: AppStyle.txtPoppinsRegular16
                                    .copyWith(height: getVerticalSize(1.50))))
                      ]))
            ]));
      case "with_products":
        return SizedBox(
            width: size.width,
            child: Stack(
              children: [
                Container(
                  width: size.width,
                  height: size.height,
                  color: ColorConstant.indigo30019,
                ),
                SingleChildScrollView(
                    child: Container(
                        width: size.width,
                        margin: getMargin(top: 14),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                  width: size.width,
                                  child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        CustomAppBar(
                                          height: getVerticalSize(80.00),
                                          leadingWidth: 0,
                                          leading: AppbarImage(
                                              height: getVerticalSize(12.00),
                                              width: getHorizontalSize(18.00),
                                              svgPath:
                                                  ImageConstant.imgArrowleft,
                                              margin: getMargin(
                                                  left: 29,
                                                  top: 18,
                                                  bottom: 18),
                                              onTap: onTapArrowleft7),
                                          centerTitle: true,
                                          title: AppbarTitle(
                                              text: "lbl_votre_panier".tr,
                                              margin: getMargin(
                                                  top: 10, bottom: 10)),
                                        )
                                      ])),
                              Padding(
                                padding: getPadding(left: 29, right: 30),
                                child: Obx(
                                  () => ListView.separated(
                                      physics: NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      separatorBuilder: (context, index) {
                                        return SizedBox(
                                            height: getVerticalSize(18.00));
                                      },
                                      itemCount: controller
                                          .productsOnBasket.value.length,
                                      itemBuilder: (context, index) {
                                        return Dismissible(
                                          background: Container(
                                            color: Colors.transparent,
                                          ),
                                          key: UniqueKey(),
                                          onDismissed:
                                              (DismissDirection direction) {
                                            controller
                                                .userSessionServiceInjected
                                                .productsOnBasket
                                                .value
                                                .removeWhere((key, value) =>
                                                    key ==
                                                    controller.productsOnBasket
                                                        .value[index]["_id"]);
                                            saveSharedPref(
                                                prefProductsOnBasket,
                                                jsonEncode(controller
                                                    .userSessionServiceInjected
                                                    .productsOnBasket
                                                    .value));
                                            controller
                                                .getAllProductOnBasketByIds();
                                          },
                                          child: ProductOnCartItem(controller
                                              .productsOnBasket.value[index]),
                                        );
                                      }),
                                ),
                              ),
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
                                                  Obx(
                                                    () => Text(
                                                        controller
                                                            .subtotal.value
                                                            .toString(),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.left,
                                                        style: AppStyle
                                                            .txtPoppinsRegular16
                                                            .copyWith(
                                                                height:
                                                                    getVerticalSize(
                                                                        1.00))),
                                                  )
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
                                                  Obx(
                                                    () => Text(
                                                        controller.total.value
                                                            .toString(),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.left,
                                                        style: AppStyle
                                                            .txtPoppinsBold16IndigoA200
                                                            .copyWith(
                                                                height:
                                                                    getVerticalSize(
                                                                        1.00))),
                                                  )
                                                ])),
                                        CustomButton(
                                          height: 54,
                                          width: 331,
                                          text: "lbl_suivant".tr,
                                          margin: getMargin(
                                              left: 2, top: 25, bottom: 71),
                                          onTap: () {
                                            if (controller
                                                    .userSessionServiceInjected
                                                    .user_token
                                                    .value ==
                                                "") {
                                              bottomSheetAuth(context);
                                            } else {
                                              controller.step.value =
                                                  "choose_location";
                                            }
                                          },
                                        )
                                      ]))
                            ])))
              ],
            ));
      case "choose_location":
        return SizedBox(
            width: size.width,
            child: Stack(
              children: [
                Container(
                  width: size.width,
                  height: size.height,
                  color: ColorConstant.indigo30019,
                ),
                SingleChildScrollView(
                    child: Container(
                        margin: getMargin(left: 29, top: 14, right: 29),
                        child: Form(
                          key: formKey,
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                CustomAppBar(
                                  height: getVerticalSize(80.00),
                                  leadingWidth: 50,
                                  leading: AppbarImage(
                                      height: getVerticalSize(12.00),
                                      width: getHorizontalSize(18.00),
                                      svgPath: ImageConstant.imgArrowleft,
                                      margin: getMargin(
                                          left: 29, top: 18, bottom: 18),
                                      onTap: onTapArrowleft7),
                                  centerTitle: true,
                                  title: AppbarTitle(
                                      text: "lbl_votre_panier".tr,
                                      margin: getMargin(top: 10, bottom: 10)),
                                ),
                                Container(
                                    width: getHorizontalSize(331.00),
                                    padding: getPadding(
                                        left: 13,
                                        top: 21,
                                        right: 13,
                                        bottom: 21),
                                    decoration: AppDecoration.outlineBlack900331
                                        .copyWith(
                                            borderRadius: BorderRadiusStyle
                                                .roundedBorder10),
                                    child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Padding(
                                              padding: getPadding(left: 2),
                                              child: Text("lbl_d_tails".tr,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.left,
                                                  style: AppStyle
                                                      .txtPoppinsBold16Black900
                                                      .copyWith(
                                                          height:
                                                              getVerticalSize(
                                                                  1.00)))),
                                          Padding(
                                              padding:
                                                  getPadding(left: 2, top: 8),
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text("lbl_sous_total".tr,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.left,
                                                        style: AppStyle
                                                            .txtPoppinsRegular16
                                                            .copyWith(
                                                                height:
                                                                    getVerticalSize(
                                                                        1.00))),
                                                    Text(
                                                        controller
                                                                .subtotal.value
                                                                .toString() +
                                                            " " +
                                                            "currency".tr,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.left,
                                                        style: AppStyle
                                                            .txtPoppinsRegular16
                                                            .copyWith(
                                                                height:
                                                                    getVerticalSize(
                                                                        1.00)))
                                                  ])),
                                          Padding(
                                              padding:
                                                  getPadding(left: 2, top: 7),
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                        "lbl_taxe_livraison".tr,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.left,
                                                        style: AppStyle
                                                            .txtPoppinsRegular16
                                                            .copyWith(
                                                                height:
                                                                    getVerticalSize(
                                                                        1.00))),
                                                    Obx(
                                                      () => Text(
                                                          controller
                                                                  .deliveryPrice
                                                                  .value
                                                                  .toString() +
                                                              " " +
                                                              "currency".tr,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          textAlign:
                                                              TextAlign.left,
                                                          style: AppStyle
                                                              .txtPoppinsRegular16
                                                              .copyWith(
                                                                  height:
                                                                      getVerticalSize(
                                                                          1.00))),
                                                    )
                                                  ])),
                                          Padding(
                                              padding:
                                                  getPadding(left: 2, top: 7),
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text("lbl_total".tr,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.left,
                                                        style: AppStyle
                                                            .txtPoppinsBold16IndigoA200
                                                            .copyWith(
                                                                height:
                                                                    getVerticalSize(
                                                                        1.00))),
                                                    Obx(
                                                      () => Text(
                                                          controller.total.value
                                                                  .toString() +
                                                              " " +
                                                              "currency".tr,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          textAlign:
                                                              TextAlign.left,
                                                          style: AppStyle
                                                              .txtPoppinsBold16IndigoA200
                                                              .copyWith(
                                                                  height:
                                                                      getVerticalSize(
                                                                          1.00))),
                                                    )
                                                  ]))
                                        ])),
                                Padding(
                                    padding: getPadding(top: 60),
                                    child: Text("lbl_livraison".tr,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.left,
                                        style: AppStyle.txtPoppinsBold16Black900
                                            .copyWith(
                                                height:
                                                    getVerticalSize(1.00)))),
                                Padding(
                                    padding: getPadding(left: 2, top: 26),
                                    child: Row(children: [
                                      CustomImageView(
                                          svgPath: ImageConstant.imgInfo,
                                          height: getSize(18.00),
                                          width: getSize(18.00),
                                          margin: getMargin(bottom: 2)),
                                      Padding(
                                          padding: getPadding(left: 17),
                                          child: InkWell(
                                            onTap: () {
                                              DropDownState(
                                                DropDown(
                                                  bottomSheetTitle: Text(
                                                    "type_package".tr,
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 20.0,
                                                    ),
                                                  ),
                                                  submitButtonChild: const Text(
                                                    'Done',
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  data: controller
                                                          .typesPackages ??
                                                      [],
                                                  selectedItems: (List<dynamic>
                                                      selectedList) {
                                                    List<String> list = [];
                                                    for (var item
                                                        in selectedList) {
                                                      if (item
                                                          is SelectedListItem) {
                                                        controller
                                                            .typePackageController
                                                            .text = item.name;
                                                        controller
                                                                .typePackageSelectedId =
                                                            item.value!;
                                                      }
                                                    }
                                                    // showSnackBar(list.toString());
                                                  },
                                                  enableMultipleSelection:
                                                      false,
                                                ),
                                              ).showModal(context);
                                            },
                                            child: CustomTextFormField(
                                              width: getSize(330),
                                              focusNode: FocusNode(),
                                              controller: controller
                                                  .typePackageController,
                                              hintText:
                                                  "lbl_choisir_type_package".tr,
                                              enabled: false,
                                              validator: (String? value) {
                                                return value == null ||
                                                        value == ""
                                                    ? "obligatory_field".tr
                                                    : null;
                                              },
                                            ),
                                          ))
                                    ])),
                                Padding(
                                    padding: getPadding(left: 2, top: 26),
                                    child: Row(children: [
                                      CustomImageView(
                                          svgPath:
                                              ImageConstant.imgLightbulbGray500,
                                          height: getSize(18.00),
                                          width: getSize(18.00),
                                          margin: getMargin(bottom: 2)),
                                      InkWell(
                                        child: Padding(
                                            padding: getPadding(left: 17),
                                            child: CustomTextFormField(
                                              width: getSize(330),
                                              focusNode: FocusNode(),
                                              controller:
                                                  controller.locationController,
                                              hintText:
                                                  "lbl_choisir_le_lieu".tr,
                                              enabled: false,
                                              // validator: (String? value) {
                                              //   return value == null ||
                                              //           value == ""
                                              //       ? "obligatory_field".tr
                                              //       : null;
                                              // },
                                            )),
                                        onTap: () {
                                          if (controller.typePackageController
                                              .text.isNotEmpty) {
                                            bottomSheetTypeChooseLocation(
                                                context);
                                          } else {
                                            appSnackBar(
                                                "error",
                                                "lbl_votre_panier".tr,
                                                "msg_choisissez_dabord_type_colis"
                                                    .tr);
                                          }
                                        },
                                      )
                                    ])),
                                Padding(
                                    padding: getPadding(left: 2, top: 26),
                                    child: Row(children: [
                                      CustomImageView(
                                          svgPath: ImageConstant.imgTime,
                                          height: getSize(18.00),
                                          width: getSize(18.00),
                                          margin: getMargin(bottom: 2)),
                                      Padding(
                                          padding: getPadding(left: 17),
                                          child: CustomDateTimeField(
                                            dateTimeController: controller
                                                .getPackageDateTimeController,
                                            width: getSize(330),
                                            hintText: "get_package_datetime".tr,
                                          ))
                                    ])),
                                Padding(
                                    padding: getPadding(left: 2, top: 26),
                                    child: Row(children: [
                                      CustomImageView(
                                          svgPath: ImageConstant.imgTime,
                                          height: getSize(18.00),
                                          width: getSize(18.00),
                                          margin: getMargin(bottom: 2)),
                                      Padding(
                                          padding: getPadding(left: 17),
                                          child: CustomDateTimeField(
                                            dateTimeController: controller
                                                .packageDeliveryDateTimeController,
                                            width: getSize(330),
                                            hintText:
                                                "package_delivery_datetime".tr,
                                          ))
                                    ])),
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
                                          child: CustomTextFormField(
                                            width: getSize(330),
                                            focusNode: FocusNode(),
                                            controller:
                                                controller.indicationController,
                                            hintText:
                                                "msg_d_crire_l_indication".tr,
                                            maxLines: 5,
                                          ))
                                    ])),
                                CustomButton(
                                  height: 54,
                                  width: 331,
                                  text: "lbl_suivant".tr,
                                  margin: getMargin(left: 1, top: 48),
                                  onTap: () async {
                                    if (formKey.currentState!.validate()) {
                                      controller.step.value = "pay_now";
                                    }
                                  },
                                )
                              ]),
                        )))
              ],
            ));
      case "pay_now":
        return SizedBox(
            width: size.width,
            child: Stack(
              children: [
                Container(
                  width: size.width,
                  height: size.height,
                  color: ColorConstant.indigo30019,
                ),
                SingleChildScrollView(
                    child: Container(
                        margin: getMargin(left: 29, top: 14, right: 29),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              CustomAppBar(
                                height: getVerticalSize(80.00),
                                leadingWidth: 50,
                                leading: AppbarImage(
                                    height: getVerticalSize(12.00),
                                    width: getHorizontalSize(18.00),
                                    svgPath: ImageConstant.imgArrowleft,
                                    margin: getMargin(
                                        left: 29, top: 18, bottom: 18),
                                    onTap: onTapArrowleft7),
                                centerTitle: true,
                                title: AppbarTitle(
                                    text: "lbl_votre_panier".tr,
                                    margin: getMargin(top: 10, bottom: 10)),
                              ),
                              Container(
                                  width: getHorizontalSize(331.00),
                                  margin: getMargin(right: 1),
                                  padding: getPadding(all: 19),
                                  decoration: AppDecoration.outlineBlack900331
                                      .copyWith(
                                          borderRadius: BorderRadiusStyle
                                              .roundedBorder10),
                                  child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                            padding: getPadding(top: 2),
                                            child: Text("lbl_d_tails".tr,
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.left,
                                                style: AppStyle
                                                    .txtPoppinsBold16Black900
                                                    .copyWith(
                                                        height: getVerticalSize(
                                                            1.00)))),
                                        Padding(
                                            padding: getPadding(top: 8),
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
                                                  Obx(
                                                    () => Text(
                                                        controller
                                                                .subtotal.value
                                                                .toString() +
                                                            " " +
                                                            "currency".tr,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.left,
                                                        style: AppStyle
                                                            .txtPoppinsRegular16
                                                            .copyWith(
                                                                height:
                                                                    getVerticalSize(
                                                                        1.00))),
                                                  )
                                                ])),
                                        Padding(
                                            padding: getPadding(top: 7),
                                            child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text("lbl_livraison".tr,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      textAlign: TextAlign.left,
                                                      style: AppStyle
                                                          .txtPoppinsRegular16
                                                          .copyWith(
                                                              height:
                                                                  getVerticalSize(
                                                                      1.00))),
                                                  Obx(
                                                    () => Text(
                                                        controller.deliveryPrice
                                                                .value
                                                                .toString() +
                                                            " " +
                                                            "currency".tr,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.left,
                                                        style: AppStyle
                                                            .txtPoppinsRegular16
                                                            .copyWith(
                                                                height:
                                                                    getVerticalSize(
                                                                        1.00))),
                                                  )
                                                ])),
                                        Padding(
                                            padding: getPadding(top: 14),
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
                                                  Obx(
                                                    () => Text(
                                                        controller.total.value
                                                                .toString() +
                                                            " " +
                                                            "currency".tr,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        textAlign:
                                                            TextAlign.left,
                                                        style: AppStyle
                                                            .txtPoppinsBold16IndigoA200
                                                            .copyWith(
                                                                height:
                                                                    getVerticalSize(
                                                                        1.00))),
                                                  )
                                                ]))
                                      ])),
                              Container(
                                  width: getHorizontalSize(331.00),
                                  margin: getMargin(top: 40),
                                  decoration: AppDecoration.outlineBlack900331
                                      .copyWith(
                                          borderRadius: BorderRadiusStyle
                                              .roundedBorder10),
                                  child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        Align(
                                            alignment: Alignment.topRight,
                                            child: InkWell(
                                              child: Container(
                                                  padding: getPadding(
                                                      left: 17,
                                                      top: 21,
                                                      right: 17,
                                                      bottom: 21),
                                                  child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .end,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      children: [
                                                        CustomImageView(
                                                            svgPath:
                                                                ImageConstant
                                                                    .imgClock,
                                                            height:
                                                                getVerticalSize(
                                                                    16.00),
                                                            width:
                                                                getHorizontalSize(
                                                                    15.00),
                                                            margin: getMargin(
                                                                bottom: 153))
                                                      ])),
                                              onTap: () {
                                                controller.step.value =
                                                    "choose_location";
                                              },
                                            )),
                                        Align(
                                            alignment: Alignment.center,
                                            child: Padding(
                                                padding: getPadding(
                                                    left: 19, right: 22),
                                                child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Text("lbl_livraison".tr,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          textAlign:
                                                              TextAlign.left,
                                                          style: AppStyle
                                                              .txtPoppinsBold16Black900
                                                              .copyWith(
                                                                  height:
                                                                      getVerticalSize(
                                                                          1.00))),
                                                      Padding(
                                                          padding: getPadding(
                                                              top: 17),
                                                          child: Row(children: [
                                                            CustomImageView(
                                                                svgPath:
                                                                    ImageConstant
                                                                        .imgLightbulbGray500,
                                                                height: getSize(
                                                                    18.00),
                                                                width: getSize(
                                                                    18.00),
                                                                margin:
                                                                    getMargin(
                                                                        bottom:
                                                                            3)),
                                                            Padding(
                                                              padding:
                                                                  getPadding(
                                                                      left: 17),
                                                              child: Text(
                                                                  "${controller.latlng.value.latitude}, ${controller.latlng.value.longitude}"
                                                                      .tr,
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                  textAlign:
                                                                      TextAlign
                                                                          .left,
                                                                  style: AppStyle
                                                                      .txtPoppinsBold14Black900
                                                                      .copyWith(
                                                                          height:
                                                                              getVerticalSize(1.00))),
                                                            )
                                                          ])),
                                                      Padding(
                                                          padding: getPadding(
                                                              top: 17),
                                                          child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                CustomImageView(
                                                                    svgPath:
                                                                        ImageConstant
                                                                            .imgMap,
                                                                    height:
                                                                        getSize(
                                                                            16.00),
                                                                    width: getSize(
                                                                        16.00),
                                                                    margin: getMargin(
                                                                        top: 1,
                                                                        bottom:
                                                                            68)),
                                                                Container(
                                                                  width:
                                                                      getHorizontalSize(
                                                                          256.00),
                                                                  child: Text(
                                                                      controller
                                                                          .indicationController
                                                                          .text,
                                                                      maxLines:
                                                                          null,
                                                                      textAlign:
                                                                          TextAlign
                                                                              .left,
                                                                      style: AppStyle
                                                                          .txtPoppinsRegular14
                                                                          .copyWith(
                                                                              height: getVerticalSize(1.50))),
                                                                )
                                                              ]))
                                                    ])))
                                      ])),
                              SizedBox(
                                height: getSize(45),
                              ),
                              RoundedLoadingButton(
                                height: 54,
                                width: 331,
                                child: Text("msg_payer_maintenant".tr,
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: "Poppins")),
                                controller: controller.btnController,
                                onPressed: () {
                                  controller.registerOrder();
                                },
                                color: ColorConstant.indigo300,
                                borderRadius: 10,
                              ),
                            ])))
              ],
            ));
    }
  }

  bottomSheetChooseLocation(
    context,
  ) {
    BitmapDescriptor markerIcon = BitmapDescriptor.defaultMarker;

    showMaterialModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      builder: (context) {
        return StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
          return SingleChildScrollView(
            controller: ModalScrollController.of(context),
            child: Container(
              width: double.infinity,
              height: size.height * 0.95,
              decoration: AppDecoration.fillWhiteA700.copyWith(
                borderRadius: BorderRadiusStyle.customBorderTL10,
              ),
              child: Stack(
                children: [
                  Container(
                    width: size.width,
                    height: size.height,
                    color: ColorConstant.indigo30019,
                  ),
                  Container(
                      width: size.width,
                      margin: getMargin(bottom: 5),
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            CustomAppBar(
                              height: getVerticalSize(50.00),
                              leadingWidth: 50,
                              leading: AppbarImage(
                                  height: getVerticalSize(10.00),
                                  width: getHorizontalSize(18.00),
                                  svgPath: ImageConstant.imgArrowleft,
                                  margin:
                                      getMargin(left: 29, top: 5, bottom: 18),
                                  onTap: () {
                                    Get.back();
                                  }),
                              centerTitle: true,
                              title: AppbarTitle(
                                  text: "lbl_choisir_le_lieu".tr,
                                  margin: getMargin(top: 10, bottom: 10)),
                            ),
                            Container(
                                height: size.height * 0.6,
                                width: size.width,
                                child: Stack(
                                    alignment: Alignment.bottomRight,
                                    children: [
                                      Obx(() => GoogleMap(
                                            mapType: MapType.normal,
                                            myLocationEnabled: true,
                                            initialCameraPosition: _kGooglePlex,
                                            onMapCreated: (GoogleMapController
                                                controller) {
                                              // _controller.complete(controller);
                                            },
                                            markers: {
                                              Marker(
                                                  markerId:
                                                      const MarkerId("marker1"),
                                                  position:
                                                      controller.latlng.value,
                                                  draggable: true,
                                                  onDragEnd: (value) {
                                                    // value is the new position
                                                    print("my position " +
                                                        value.toString());
                                                  },
                                                  icon: markerIcon),
                                            },
                                            onTap: (LatLng location) {
                                              print("my location " +
                                                  location.toString());
                                              controller.latlng.value =
                                                  location;
                                              controller.getDeliveryPrice();
                                              controller
                                                      .locationController.text =
                                                  "${location.latitude} ,${location.longitude}";
                                            },
                                          ))
                                    ])),
                            Align(
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                    padding: getPadding(left: 29, top: 26),
                                    child: Text("msg_ou_livrer_le_colis".tr,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.left,
                                        style: AppStyle.txtPoppinsBold16Black900
                                            .copyWith(
                                                height:
                                                    getVerticalSize(1.00))))),
                            Container(
                                margin: getMargin(left: 28, top: 16, right: 29),
                                padding: getPadding(
                                    left: 15, top: 9, right: 15, bottom: 9),
                                decoration: AppDecoration.outlineBlack900331
                                    .copyWith(
                                        borderRadius:
                                            BorderRadiusStyle.roundedBorder10),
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
                                            Obx(
                                              () => Text(
                                                  "${controller.latlng.value.latitude}, ${controller.latlng.value.longitude}",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.left,
                                                  style: AppStyle
                                                      .txtPoppinsBold14Black900
                                                      .copyWith(
                                                          height:
                                                              getVerticalSize(
                                                                  1.00))),
                                            ),
                                            // Obx(()
                                          ]),
                                      Padding(
                                          padding:
                                              getPadding(top: 8, bottom: 8),
                                          child: Obx(
                                            () => Text(
                                                controller.deliveryPrice.value
                                                    .toString(),
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.left,
                                                style: AppStyle
                                                    .txtPoppinsBold14Indigo300
                                                    .copyWith(
                                                        height: getVerticalSize(
                                                            1.00))),
                                          ))
                                    ])),
                            CustomButton(
                                height: 54,
                                onTap: () {
                                  Get.back();
                                },
                                width: 331,
                                text: "msg_confirmer_le_lieu".tr,
                                margin: getMargin(top: 29))
                          ]))
                ],
              ),
            ),
          );
        });
      },
    );
  }

  bottomSheetChooseSharedLocation(
    context,
  ) {
    showMaterialModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      builder: (context) {
        return StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
          return SingleChildScrollView(
            controller: ModalScrollController.of(context),
            child: Container(
              width: double.infinity,
              height: size.height * 0.95,
              decoration: AppDecoration.fillWhiteA700.copyWith(
                borderRadius: BorderRadiusStyle.customBorderTL10,
              ),
              child: Stack(
                children: [
                  Container(
                    width: size.width,
                    height: size.height,
                    color: ColorConstant.indigo30019,
                  ),
                  Container(
                      width: size.width,
                      margin: getMargin(bottom: 5),
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            CustomAppBar(
                              height: getVerticalSize(50.00),
                              leadingWidth: 50,
                              leading: AppbarImage(
                                  height: getVerticalSize(10.00),
                                  width: getHorizontalSize(18.00),
                                  svgPath: ImageConstant.imgArrowleft,
                                  margin:
                                      getMargin(left: 29, top: 5, bottom: 18),
                                  onTap: () {
                                    Get.back();
                                  }),
                              centerTitle: true,
                              title: AppbarTitle(
                                  text: "lbl_choisir_le_lieu".tr,
                                  margin: getMargin(top: 10, bottom: 10)),
                            ),
                            Container(
                                height: size.height * 0.6,
                                width: size.width,
                                child: SingleChildScrollView(
                                  child: Container(
                                      width: size.width,
                                      padding: getPadding(
                                          left: 28,
                                          top: 30,
                                          right: 28,
                                          bottom: 30),
                                      child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Padding(
                                                padding:
                                                    getPadding(left: 1, top: 5),
                                                child: Text(
                                                    "msg_partager_avec_moi".tr,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    textAlign: TextAlign.left,
                                                    style: AppStyle
                                                        .txtPoppinsBold16Black)),
                                            Obx(() => controller
                                                    .loading_share_tos.value
                                                ? Container(
                                                    width: size.width,
                                                    margin: getMargin(
                                                        top: 10, bottom: 10),
                                                    child: Row(
                                                      children: [
                                                        CircularProgressIndicator(
                                                          color: ColorConstant
                                                              .indigo300,
                                                        ),
                                                        SizedBox(
                                                          width: getSize(15),
                                                        ),
                                                        Container(
                                                            child: Text(
                                                                "loading".tr,
                                                                maxLines: null,
                                                                textAlign:
                                                                    TextAlign
                                                                        .left,
                                                                style: AppStyle
                                                                    .txtMontserratRomanRegular14
                                                                    .copyWith(
                                                                        height:
                                                                            getVerticalSize(2.00))))
                                                      ],
                                                    ))
                                                : Column(
                                                    children: [
                                                      ...controller
                                                          .share_tos.value
                                                    ],
                                                  )),
                                          ])),
                                )),
                            Align(
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                    padding: getPadding(left: 29, top: 26),
                                    child: Text("msg_ou_livrer_le_colis".tr,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.left,
                                        style: AppStyle.txtPoppinsBold16Black900
                                            .copyWith(
                                                height:
                                                    getVerticalSize(1.00))))),
                            Container(
                                margin: getMargin(left: 28, top: 16, right: 29),
                                padding: getPadding(
                                    left: 15, top: 9, right: 15, bottom: 9),
                                decoration: AppDecoration.outlineBlack900331
                                    .copyWith(
                                        borderRadius:
                                            BorderRadiusStyle.roundedBorder10),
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
                                            Obx(
                                              () => Text(
                                                  "${controller.latlng.value.latitude}, ${controller.latlng.value.longitude}",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.left,
                                                  style: AppStyle
                                                      .txtPoppinsBold14Black900
                                                      .copyWith(
                                                          height:
                                                              getVerticalSize(
                                                                  1.00))),
                                            ),
                                          ]),
                                      Padding(
                                          padding:
                                              getPadding(top: 8, bottom: 8),
                                          child: Obx(
                                            () => Text(
                                                controller.deliveryPrice.value
                                                    .toString(),
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.left,
                                                style: AppStyle
                                                    .txtPoppinsBold14Indigo300
                                                    .copyWith(
                                                        height: getVerticalSize(
                                                            1.00))),
                                          ))
                                    ])),
                            CustomButton(
                                height: 54,
                                onTap: () {
                                  Get.back();
                                },
                                width: 331,
                                text: "msg_confirmer_le_lieu".tr,
                                margin: getMargin(top: 29))
                          ]))
                ],
              ),
            ),
          );
        });
      },
    );
  }

  bottomSheetTypeChooseLocation(context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return SingleChildScrollView(
              controller: ModalScrollController.of(context),
              child: Container(
                width: double.infinity,
                decoration: AppDecoration.fillWhiteA700.copyWith(
                  borderRadius: BorderRadiusStyle.customBorderTL10,
                ),
                child: Stack(
                  children: [
                    Container(
                        color: ColorConstant.indigo30019,
                        padding: EdgeInsets.only(top: 15),
                        width: size.width,
                        margin: getMargin(bottom: 5),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              CustomAppBar(
                                height: getVerticalSize(50.00),
                                leadingWidth: 50,
                                leading: AppbarImage(
                                    height: getVerticalSize(10.00),
                                    width: getHorizontalSize(18.00),
                                    svgPath: ImageConstant.imgArrowleft,
                                    margin:
                                        getMargin(left: 29, top: 5, bottom: 18),
                                    onTap: () {
                                      Get.back();
                                    }),
                                centerTitle: true,
                                title: AppbarTitle(
                                    text: "lbl_choisir_le_lieu".tr,
                                    margin: getMargin(top: 10, bottom: 10)),
                              ),
                              Container(
                                child: new Wrap(
                                  children: <Widget>[
                                    new ListTile(
                                        leading:
                                            new Icon(Icons.location_on_sharp),
                                        title: new Text("lbl_my_location".tr),
                                        onTap: () {
                                          bottomSheetChooseLocation(context);
                                        }),
                                    new ListTile(
                                      leading:
                                          new Icon(Icons.location_searching),
                                      title: new Text("lbl_share_location".tr),
                                      onTap: () {
                                        bottomSheetChooseSharedLocation(
                                            context);
                                      },
                                    ),
                                  ],
                                ),
                              )
                            ]))
                  ],
                ),
              ),
            );
          });
        });
  }

  bottomSheetAuth(context) {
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
                  Text("title_identification".tr,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.left,
                      style: AppStyle.txtPoppinsBold14Red400
                          .copyWith(height: getVerticalSize(1.00))),
                  SizedBox(
                    height: 20,
                  ),
                  Text("msg_identification".tr,
                      overflow: TextOverflow.clip,
                      textAlign: TextAlign.center,
                      style: AppStyle.txtPoppinsRegular20
                          .copyWith(height: getVerticalSize(1.50))),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CustomButton(
                        height: 54,
                        width: size.width * 0.35,
                        text: "msg_me_connecter".tr,
                        margin: getMargin(
                          top: 26,
                          bottom: 5,
                        ),
                        alignment: Alignment.center,
                        onTap: () {
                          Get.toNamed(AppRoutes.connexionScreen);
                        },
                      ),
                      CustomButton(
                        height: 54,
                        width: size.width * 0.35,
                        text: "msg_minscrire".tr,
                        margin: getMargin(
                          top: 26,
                          bottom: 5,
                        ),
                        alignment: Alignment.center,
                        onTap: () {
                          Get.toNamed(AppRoutes.inscriptionClientPhoneScreen);
                        },
                      )
                    ],
                  )
                ],
              ),
            ));
  }
}
