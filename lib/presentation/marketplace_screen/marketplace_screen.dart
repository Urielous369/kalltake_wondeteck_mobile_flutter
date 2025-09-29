import '../../widgets/common_loading_row.dart';
import '../marketplace_screen/widgets/marketplace_item_widget.dart';
import 'controller/marketplace_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/custom_app_bar.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';
import 'package:zpickup_mobile/widgets/custom_search_view.dart';


class MarketplaceScreen extends StatelessWidget {
  MarketplaceController controller =
      Get.put(MarketplaceController());
  final _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: ColorConstant.whiteA700,
        appBar: PreferredSize(
          preferredSize: Size(
            getHorizontalSize(MediaQuery.of(context).size.width),
            getVerticalSize(
              100.00,
            ),
          ),
          child: CustomAppBar(
            height: getVerticalSize(
              100.00,
            ),
            leadingWidth: 51,
            leading: AppbarImage(
              height: getVerticalSize(
                13.00,
              ),
              width: getHorizontalSize(
                20.00,
              ),
              svgPath: ImageConstant.imgMenu,
              margin: getMargin(
                left: 31,
                top: 67,
                bottom: 20,
              ),
            ),
            centerTitle: true,
            title: AppbarImage(
              height: getVerticalSize(
                20.00,
              ),
              width: getHorizontalSize(
                62.00,
              ),
              imagePath: ImageConstant.imgZpickuplogo2,
              margin: getMargin(
                top: 64,
                bottom: 16,
              ),
            ),
            actions: [
              Container(
                height: getVerticalSize(
                  24.00,
                ),
                width: getHorizontalSize(
                  20.00,
                ),
                margin: getMargin(
                  left: 115,
                  top: 60,
                  right: 29,
                  bottom: 16,
                ),
                child: Stack(
                  alignment: Alignment.topRight,
                  children: [
                    AppbarImage(
                      height: getVerticalSize(
                        21.00,
                      ),
                      width: getHorizontalSize(
                        20.00,
                      ),
                      svgPath: ImageConstant.imgNotification,
                      margin: getMargin(
                        top: 3,
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        height: getSize(
                          10.00,
                        ),
                        width: getSize(
                          10.00,
                        ),
                        margin: getMargin(
                          left: 10,
                          bottom: 14,
                        ),
                        decoration: BoxDecoration(
                          color: ColorConstant.deepOrange100,
                          borderRadius: BorderRadius.circular(
                            getHorizontalSize(
                              5.00,
                            ),
                          ),
                          border: Border.all(
                            color: ColorConstant.gray100,
                            width: getHorizontalSize(
                              1.00,
                            ),
                            // strokeAlign: StrokeAlign.outside,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            styleType: Style.bgFillIndigo30019,
          ),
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
              NotificationListener<ScrollEndNotification>(
                onNotification: (scrollEnd) {
                  if (_scrollController.offset >=
                      _scrollController.position.maxScrollExtent) {
                    // scrolled to the bottom
                    //end of scroll
                    controller.getAllProductByCategory();
                  }
                  return false;
                },
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: Padding(
                    padding: getPadding(
                      left: 28,
                      top: 13,
                      bottom: 5,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CustomSearchView(
                          width: 332,
                          focusNode: FocusNode(),
                          controller: controller.groupThirtySixController,
                          hintText: "lbl_rechercher".tr,
                          margin: getMargin(
                            left: 1,
                          ),
                          suffix: Padding(
                            padding: EdgeInsets.only(
                              right: getHorizontalSize(
                                15.00,
                              ),
                            ),
                            child: IconButton(
                              onPressed: () {
                                controller.groupThirtySixController.clear();
                              },
                              icon: Icon(
                                Icons.clear,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ),
                          suffixConstraints: BoxConstraints(
                            maxHeight: getVerticalSize(
                              50.00,
                            ),
                          ),
                          onEditingComplete: () {},
                        ),
                        Padding(
                          padding: getPadding(
                            top: 25,
                          ),
                          child: Text(
                            "lbl_cat_gories".tr,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.left,
                            style: AppStyle.txtPoppinsBold16Black900.copyWith(
                              height: getVerticalSize(
                                1.00,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: getPadding(
                            left: 1,
                            top: 10,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Obx(
                                () => CustomButton(
                                  height: 36,
                                  width: 60,
                                  text: "lbl_tous".tr,
                                  margin: getMargin(
                                    bottom: 2,
                                  ),
                                  variant:
                                      controller.presentCategoryId.value == ""
                                          ? ButtonVariant.OutlineBlack90011
                                          : ButtonVariant.OutlineBlack90011_1,
                                  shape: ButtonShape.RoundedBorder6,
                                  padding: ButtonPadding.PaddingAll8,
                                  fontStyle:
                                      controller.presentCategoryId.value == ""
                                          ? ButtonFontStyle.PoppinsSemiBold12
                                          : ButtonFontStyle
                                              .PoppinsSemiBold12Indigo300,
                                  onTap: () {
                                    controller.presentCategoryId.value = "";
                                    controller.getAllProductByCategory();
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Container(
                                  height: 100,
                                  width: size.width * 0.7,
                                  child: Obx(() =>
                                      controller.categories.isNotEmpty
                                          ? CategoriesView(context: context)
                                          : Container()))
                            ],
                          ),
                        ),
                        Padding(
                          padding: getPadding(
                            left: 1,
                            top: 30,
                            right: 29,
                          ),
                          child: Obx(
                            () => controller.loading.value
                                ? Column(
                                    children: [
                                      CommonLoadingRow(),
                                      SizedBox(
                                        height: size.height * 0.02,
                                      ),
                                      CommonLoadingRow()
                                    ],
                                  )
                                : GridView.builder(
                                    shrinkWrap: true,
                                    // controller: _scrollController,
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      mainAxisExtent: getVerticalSize(
                                        164.00,
                                      ),
                                      crossAxisCount: 2,
                                      mainAxisSpacing: getHorizontalSize(
                                        16.00,
                                      ),
                                      crossAxisSpacing: getHorizontalSize(
                                        16.00,
                                      ),
                                    ),
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount: controller.products.length,
                                    itemBuilder: (context, index) {
                                      return InkWell(
                                        child: MarketplaceItemWidget(
                                          controller.products[index],
                                        ),
                                        onTap: () {
                                          Get.toNamed(AppRoutes.detailsProductScreen, arguments: [controller.products[index]] );
                                        },
                                      );
                                    },
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget CategoriesView({required BuildContext context}) {
    return Text("data"); /*VxSwiper.builder(
      height: 36,
      itemCount: controller.categories.length,
      itemBuilder: (BuildContext context, int index) {
        return Obx(
          () => CustomButton(
            height: 37,
            width: 135,
            text: controller.categories[index][categoryName],
            margin: getMargin(
              top: 1,
            ),
            variant: controller.presentCategoryId.value ==
                    controller.categories[index][categoryId]
                ? ButtonVariant.OutlineBlack90011
                : ButtonVariant.OutlineBlack90011_1,
            shape: ButtonShape.RoundedBorder6,
            padding: ButtonPadding.PaddingT8,
            fontStyle: controller.presentCategoryId.value ==
                    controller.categories[index][categoryId]
                ? ButtonFontStyle.PoppinsSemiBold12
                : ButtonFontStyle.PoppinsSemiBold12Indigo300,
            // prefixWidget: Container(
            //   margin: getMargin(
            //     right: 10,
            //   ),
            //   child: CustomImageView(
            //     svgPath: ImageConstant.imgMusic,
            //   ),
            // ),
            onTap: () {
              controller.presentCategoryId.value =
                  controller.categories[index][categoryId];
              controller.getAllProductByCategory();
            },
          ),
        );
      },
      viewportFraction: 0.55,
      autoPlay: false,
      autoPlayAnimationDuration: 3.seconds,
      autoPlayCurve: Curves.linear,
      enableInfiniteScroll: true,
    )*/;
  }
}
