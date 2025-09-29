import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';

// ignore: must_be_immutable
class ListmacbookprolapItemWidget extends StatelessWidget {
  ListmacbookprolapItemWidget(this.listmacbookprolapItemModelObj);

  dynamic listmacbookprolapItemModelObj;


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: getPadding(
        left: 17,
        top: 16,
        right: 17,
        bottom: 16,
      ),
      decoration: AppDecoration.outlineBlack900331.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder10,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgMacbookprolap,
            height: getSize(
              90.00,
            ),
            width: getSize(
              90.00,
            ),
            margin: getMargin(
              top: 4,
              bottom: 1,
            ),
          ),
          Padding(
            padding: getPadding(
              left: 22,
              top: 26,
              bottom: 22,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "lbl_mackbook_pro_ii".tr,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.left,
                  style: AppStyle.txtPoppinsRegular16.copyWith(
                    height: getVerticalSize(
                      1.00,
                    ),
                  ),
                ),
                Padding(
                  padding: getPadding(
                    top: 1,
                  ),
                  child: Text(
                    "lbl_6_000_fcfa".tr,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.left,
                    style: AppStyle.txtPoppinsBold14.copyWith(
                      height: getVerticalSize(
                        1.00,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: getMargin(
              left: 30,
            ),
            padding: getPadding(
              left: 4,
              top: 6,
              right: 4,
              bottom: 6,
            ),
            decoration: AppDecoration.fillWhiteA700.copyWith(
              borderRadius: BorderRadiusStyle.roundedBorder5,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  height: getVerticalSize(
                    24.00,
                  ),
                  width: getHorizontalSize(
                    23.00,
                  ),
                  child: Stack(
                    alignment: Alignment.centerRight,
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Container(
                          height: getSize(
                            23.00,
                          ),
                          width: getSize(
                            23.00,
                          ),
                          decoration: BoxDecoration(
                            color: ColorConstant.deepOrange100,
                            borderRadius: BorderRadius.circular(
                              getHorizontalSize(
                                11.00,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: getPadding(
                            right: 6,
                          ),
                          child: Text(
                            "lbl3".tr,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.left,
                            style: AppStyle.txtPoppinsBold16.copyWith(
                              height: getVerticalSize(
                                1.00,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: getPadding(
                    top: 4,
                    right: 8,
                  ),
                  child: Text(
                    "lbl_1".tr,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.left,
                    style: AppStyle.txtPoppinsMedium16.copyWith(
                      height: getVerticalSize(
                        1.00,
                      ),
                    ),
                  ),
                ),
                Container(
                  height: getVerticalSize(
                    24.00,
                  ),
                  width: getHorizontalSize(
                    23.00,
                  ),
                  margin: getMargin(
                    top: 4,
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Container(
                          height: getSize(
                            23.00,
                          ),
                          width: getSize(
                            23.00,
                          ),
                          decoration: BoxDecoration(
                            color: ColorConstant.deepOrange100,
                            borderRadius: BorderRadius.circular(
                              getHorizontalSize(
                                11.00,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: Text(
                          "lbl2".tr,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.left,
                          style: AppStyle.txtPoppinsBold16.copyWith(
                            height: getVerticalSize(
                              1.00,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
