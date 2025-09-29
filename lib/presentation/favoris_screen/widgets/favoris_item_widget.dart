import '../controller/favoris_controller.dart';
import '../models/favoris_item_model.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';

// ignore: must_be_immutable
class FavorisItemWidget extends StatelessWidget {
  FavorisItemWidget(this.favorisItemModelObj);

  FavorisItemModel favorisItemModelObj;

  var controller = Get.find<FavorisController>();

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      margin: EdgeInsets.all(0),
      color: ColorConstant.whiteA700,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusStyle.roundedBorder10,
      ),
      child: Container(
        height: getVerticalSize(
          163.00,
        ),
        width: getHorizontalSize(
          158.00,
        ),
        decoration: AppDecoration.outlineBlack90011.copyWith(
          borderRadius: BorderRadiusStyle.roundedBorder10,
        ),
        child: Stack(
          alignment: Alignment.bottomLeft,
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                margin: getMargin(
                  bottom: 52,
                ),
                padding: getPadding(
                  left: 10,
                  top: 3,
                  right: 10,
                  bottom: 3,
                ),
                decoration: AppDecoration.fillWhiteA700.copyWith(
                  borderRadius: BorderRadiusStyle.roundedBorder10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomImageView(
                      imagePath: ImageConstant.imgMacbookprolap,
                      height: getSize(
                        104.00,
                      ),
                      width: getSize(
                        104.00,
                      ),
                      margin: getMargin(
                        top: 1,
                      ),
                    ),
                    CustomImageView(
                      svgPath: ImageConstant.imgLightbulb,
                      height: getVerticalSize(
                        11.00,
                      ),
                      width: getHorizontalSize(
                        13.00,
                      ),
                      margin: getMargin(
                        left: 4,
                        top: 6,
                        bottom: 87,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: getPadding(
                  left: 9,
                  bottom: 31,
                ),
                child: Text(
                  "lbl_macbook_pro_11".tr,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.left,
                  style: AppStyle.txtPoppinsRegular14.copyWith(
                    height: getVerticalSize(
                      1.00,
                    ),
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: getPadding(
                  left: 9,
                  bottom: 12,
                ),
                child: Text(
                  "lbl_560_000_fcfa".tr,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.left,
                  style: AppStyle.txtPoppinsBold12.copyWith(
                    height: getVerticalSize(
                      1.00,
                    ),
                  ),
                ),
              ),
            ),
            CustomImageView(
              imagePath: ImageConstant.imgEllipse12,
              height: getSize(
                24.00,
              ),
              width: getSize(
                24.00,
              ),
              radius: BorderRadius.circular(
                getHorizontalSize(
                  12.00,
                ),
              ),
              alignment: Alignment.bottomRight,
              margin: getMargin(
                right: 10,
                bottom: 17,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
