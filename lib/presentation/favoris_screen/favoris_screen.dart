import '../marketplace_screen/widgets/marketplace_item_widget.dart';
import 'controller/favoris_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/app_bar/custom_app_bar.dart';

class FavorisScreen extends GetWidget<FavorisController> {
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
                      margin: getMargin(left: 29, top: 22, bottom: 21),
                      onTap: onTapArrowleft16),
                  centerTitle: true,
                  title: AppbarTitle(text: "lbl_favoris".tr),
                styleType: Style.bgFillIndigo30019,
              ),
            ),
            body: Container(
                width: size.width,
                child: Stack(
                  children: [
                    Container(
                      width: size.width,
                      height: size.height,
                      color: ColorConstant.indigo30019,
                    ),
                    Padding(
                        padding: getPadding(left: 29, top: 12, right: 29),
                        child: Obx(() => controller.loading.value
                            ? Container(
                            width: getHorizontalSize(284.00),
                            margin: getMargin(
                                left: 53,
                                top: 120,
                                right: 53,
                                bottom: 5),
                            child: Column(
                                mainAxisAlignment:
                                MainAxisAlignment.start,
                                children: [
                                  CircularProgressIndicator(
                                    color: ColorConstant.indigo300,
                                  ),
                                  SizedBox(
                                    height: getSize(25),
                                  ),
                                  Container(
                                      width:
                                      getHorizontalSize(230.00),
                                      child: Text("loading".tr,
                                          maxLines: null,
                                          textAlign:
                                          TextAlign.center,
                                          style: AppStyle
                                              .txtMontserratRomanRegular14
                                              .copyWith(
                                              height:
                                              getVerticalSize(
                                                  2.00)))),
                                ]))
                            : (controller.products.value.length == 0
                            ? Container(
                          width: size.width,
                          height: size.height * 0.6,
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.center,
                            mainAxisAlignment:
                            MainAxisAlignment.center,
                            children: [
                              Container(
                                width: getSize(250),
                                height: getSize(250),
                                child: Image(
                                  image: AssetImage(
                                      ImageConstant
                                          .imgGroup8),
                                ),
                              ),
                              Container(
                                  width: getHorizontalSize(
                                      222.00),
                                  child: Text(
                                      "msg_oups_aucune_wishlist"
                                          .tr,
                                      maxLines: null,
                                      textAlign:
                                      TextAlign.center,
                                      style: AppStyle
                                          .txtPoppinsBold30
                                          .copyWith(
                                          height:
                                          getVerticalSize(
                                              2.00))))
                            ],
                          ),
                        )
                            : GridView.builder(
                            shrinkWrap: true,
                            gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                                mainAxisExtent: getVerticalSize(164.00),
                                crossAxisCount: 2,
                                mainAxisSpacing: getHorizontalSize(16.00),
                                crossAxisSpacing: getHorizontalSize(16.00)),
                            physics: BouncingScrollPhysics(),
                            itemCount: controller
                                .products.value.length,
                            itemBuilder: (context, index) {
                              dynamic model = controller
                                  .products.value[index];
                              return InkWell(
                                child: MarketplaceItemWidget(
                                  controller.products[index],
                                ),
                                onTap: () {
                                  Get.toNamed(AppRoutes.detailsProductScreen, arguments: [controller.products[index]] );
                                },
                              );
                            }))))
                  ],
                ))));
  }

  onTapArrowleft16() {
    Get.back();
  }
}
