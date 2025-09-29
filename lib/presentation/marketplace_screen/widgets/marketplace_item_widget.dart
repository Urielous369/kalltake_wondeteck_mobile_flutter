import 'dart:async';

import '../../../app/getxservice/UserSessionServiceInjected.dart';
import '../../../data/functions/Functions.dart';
import '../controller/marketplace_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';

// ignore: must_be_immutable
class MarketplaceItemWidget extends StatelessWidget {
  MarketplaceItemWidget(this.product);

  dynamic product;

  var controller = Get.find<MarketplaceController>();

  RxList favoritesProductsIds = RxList();

  UserSessionServiceInjected userSessionServiceInjected = Get.find<UserSessionServiceInjected>();


  @override
  Widget build(BuildContext context) {
    Timer.periodic(Duration(milliseconds: 100), (timer) {
      favoritesProductsIds.value = userSessionServiceInjected.favoris;
    });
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
                      url: originUrl + product[imageCropped],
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
                    Obx(() =>
                      CustomImageView(
                        svgPath: favoritesProductsIds.value.contains(product[productId]) ? ImageConstant.imgLightbulb : ImageConstant.imgFavoriteGray500,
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
                        onTap: () {
                          addOrRemoveFavoriteProducts(
                              productId: product[productId]);
                        },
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
                  product[productName],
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
                  "${product[productPrice].toString()} FCFA",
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
              url: originUrl + product[merchant][merchantLogo],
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
