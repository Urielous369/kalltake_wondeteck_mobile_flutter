import 'package:zpickup_mobile/core/utils/responsive_layout.dart';
import 'package:zpickup_mobile/presentation/splash_screen/mobile/widgets/custom_logo_1_imageview_mobile.dart';
import 'package:zpickup_mobile/presentation/splash_screen/tablet/widgets/custom_logo_1_imageview_tablet.dart' show CustomLogo1ImageViewForTablet;

import 'controller/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';

class SplashScreen extends GetWidget<SplashController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        backgroundColor: ColorConstant.indigo300,
        body: Container(
            width: size.width,
            height: size.height,
            decoration: BoxDecoration(
                color: ColorConstant.whiteA700,
                image: DecorationImage(
                    image: AssetImage(ImageConstant.imgDotSplash),
                    fit: BoxFit.contain)),
            child: Container(
                width: size.width,
                padding: getPadding(top: 24, bottom: 24),
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Spacer(),
                      ResponsiveLayout(mobile: CustomLogo1ImageViewForMobile(), tablet: CustomLogo1ImageViewForTablet(), ),

                    ]))));
  }
}


