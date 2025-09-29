// ignore_for_file: must_be_immutable


import 'package:flutter/material.dart';
import 'common_loading.dart';
import 'package:zpickup_mobile/core/app_export.dart';

class CommonLoadingRow extends StatelessWidget {
  CommonLoadingRow();

  @override
  Widget build(BuildContext context) {
    return _buildImageView();
  }

  Widget _buildImageView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Align(
            alignment: Alignment.center,
            child: ClipRRect(
                 borderRadius: BorderRadius.circular(
                  getHorizontalSize(
                    18.00,
                  ),
                ),
                child: Container(
                    decoration: AppDecoration.outlineBlack90011.copyWith(
                      borderRadius: BorderRadiusStyle.roundedBorder10,
                    ),
                    child: CommonLoading(
                      size.width * 0.4,
                      size.height * 0.18,
                    )))),
        SizedBox(
          width: size.width * 0.02,
        ),
        Align(
            alignment: Alignment.center,
            child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  getHorizontalSize(
                    18.00,
                  ),
                ),
                child: Container(
                    decoration: AppDecoration.outlineBlack90011.copyWith(
                      borderRadius: BorderRadiusStyle.roundedBorder10,
                    ),
                    child: CommonLoading(
                      size.width * 0.4,
                      size.height * 0.18,
                    )))),
      ],
    );
  }
}
