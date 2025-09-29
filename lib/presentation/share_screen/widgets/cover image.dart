import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';

class CoverImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 250,
      decoration: BoxDecoration(
        color: ColorConstant.indigo30019,
        image: DecorationImage(
          image: AssetImage(ImageConstant.shareScreenCover),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
