// ignore_for_file: must_be_immutable


import 'package:flutter/material.dart';

import '../core/constants/constants.dart';
import '../core/utils/color_constant.dart';
import '../core/utils/image_constant.dart';
import '../core/utils/size_utils.dart';
import '../theme/app_decoration.dart';
import '../theme/app_style.dart';
import 'custom_image_view.dart';

class CustomItemSharePositionView extends StatelessWidget {

  CustomItemSharePositionView({
    this.user,
    this.latitude,
    this.longitude,
    this.country
  });

  dynamic user;
  String? latitude;
  String? longitude;
  String? country;

  @override
  Widget build(BuildContext context) {
    return  _buildWidget();
  }

  Widget _buildWidget() {
    return Container(
        width: getHorizontalSize(333.00),
        margin: getMargin(top: 18),
        padding: getPadding(
            left: 15, top: 11, right: 15, bottom: 11),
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
        child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                  padding: getPadding(right: 4),
                  child: Row(children: [
                    user["photo"]==null ? Container(
                        height: getSize(73.00),
                        width: getSize(73.00),
                        padding: getPadding(all: 7),
                        decoration: AppDecoration
                            .fillIndigo300
                            .copyWith(
                            borderRadius:
                            BorderRadiusStyle
                                .roundedBorder36),
                        child: Stack(children: [
                          CustomImageView(
                              imagePath:
                              ImageConstant.imgProfil3,
                              height: getSize(59.00),
                              width: getSize(59.00),
                              alignment: Alignment
                                  .center)
                        ])) :
                    CustomImageView(
                        url: originUrl +user["photo"],
                        height: getSize(20.00),
                        width: getSize(20.00),
                        radius: BorderRadius.circular(
                            getHorizontalSize(10.00))),
                    Padding(
                        padding: getPadding(left: 9, top: 1),
                        child: Text(user["firstname"]+" "+user["lastname"],
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.left,
                            style: AppStyle
                                .txtPoppinsRegular12)),
                    Spacer(),
                  /*  CustomImageView(
                        svgPath:
                        ImageConstant.imgArrowrightRed400,
                        height: getSize(10.00),
                        width: getSize(10.00),
                        margin: getMargin(top: 5, bottom: 5))*/
                  ])),
              Padding(
                  padding: getPadding(top: 14),
                  child: Text(latitude!+","+longitude!,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.left,
                      style: AppStyle.txtPoppinsBold14)),
              Padding(
                  padding: getPadding(bottom: 2),
                  child: Text(country!,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.left,
                      style: AppStyle.txtPoppinsRegular12))
            ]));
  }

}
