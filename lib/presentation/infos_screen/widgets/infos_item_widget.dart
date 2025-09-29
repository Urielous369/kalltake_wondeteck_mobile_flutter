import '../controller/infos_controller.dart';
import '../models/infos_item_model.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';

// ignore: must_be_immutable
class InfosItemWidget extends StatelessWidget {
  InfosItemWidget(this.infosItemModelObj);

  InfosItemModel infosItemModelObj;

  var controller = Get.find<InfosController>();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomImageView(
          svgPath: ImageConstant.imgLock,
          height: getSize(
            20.00,
          ),
          width: getSize(
            20.00,
          ),
          margin: getMargin(
            bottom: 20,
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "lbl4".tr,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.left,
              style: AppStyle.txtPoppinsBold16Black900.copyWith(
                height: getVerticalSize(
                  1.00,
                ),
              ),
            ),
            Container(
              height: getVerticalSize(
                1.00,
              ),
              width: getHorizontalSize(
                295.00,
              ),
              margin: getMargin(
                top: 14,
              ),
              decoration: BoxDecoration(
                color: ColorConstant.indigo3007f,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
