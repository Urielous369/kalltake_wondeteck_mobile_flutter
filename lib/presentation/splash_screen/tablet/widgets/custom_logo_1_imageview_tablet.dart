import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:intram_sdk_flutter/core/size_utils.dart';
import 'package:lottie/lottie.dart';
import 'package:zpickup_mobile/core/utils/image_constant.dart';
import 'package:zpickup_mobile/core/utils/responsive_layout.dart';
import 'package:zpickup_mobile/theme/app_style.dart';
import 'package:zpickup_mobile/widgets/custom_image_view.dart';

class CustomLogo1ImageViewForTablet extends StatefulWidget {
  const CustomLogo1ImageViewForTablet({
    Key? key,
  }) : super(key: key);

  @override
  State<CustomLogo1ImageViewForTablet> createState() => _CustomLogo1ImageViewForTabletState();
}

class _CustomLogo1ImageViewForTabletState extends State<CustomLogo1ImageViewForTablet> {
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

  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomImageView(
            imagePath: ImageConstant.imgKallTakeLogo1,
            height: ResponsiveLayout.isLandscape(context)  ? getVerticalSize(375.00) : getVerticalSize(150.00),
            width: ResponsiveLayout.isLandscape(context) ? getHorizontalSize(275.00) : getHorizontalSize(275.00)),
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