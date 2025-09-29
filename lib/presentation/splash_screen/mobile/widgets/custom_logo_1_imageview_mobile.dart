import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:intram_sdk_flutter/core/size_utils.dart';
import 'package:zpickup_mobile/core/utils/image_constant.dart';
import 'package:zpickup_mobile/theme/app_style.dart';
import 'package:zpickup_mobile/widgets/custom_image_view.dart';
import 'package:lottie/lottie.dart';

class CustomLogo1ImageViewForMobile extends StatefulWidget {
  const CustomLogo1ImageViewForMobile({
    Key? key,
  }) : super(key: key);

  @override
  State<CustomLogo1ImageViewForMobile> createState() => _CustomLogo1ImageViewForMobileState();
}

class _CustomLogo1ImageViewForMobileState extends State<CustomLogo1ImageViewForMobile> {
  bool _showAnimation = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _showAnimation = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomImageView(
            imagePath: ImageConstant.imgKallTakeLogo1,
            height: getVerticalSize(100.00),
            width: getHorizontalSize(100.00)),
        SizedBox(height: 250,),
        _showAnimation
            ? Lottie.asset(
                "assets/lotties/loading_dots.json",
                width: getHorizontalSize(100),
                height: getVerticalSize(100),
              )
            : const SizedBox()
      ],
    );
  }
}