import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/image_constant.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/presentation/notification_detail_screen/controller/notification_detail_controller.dart';
import 'package:zpickup_mobile/theme/app_style.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/custom_image_view.dart';

class NotificationDetailScreen extends GetWidget<NotificationDetailController> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        title: AppbarTitle(text: "lbl_notification_details".tr),
        backgroundColor: ColorConstant.indigo30019,
        elevation: 0,
        centerTitle: true,
        leading: AppbarImage(
            height: getVerticalSize(12.00),
            width: getHorizontalSize(18.00),
            svgPath: ImageConstant.imgArrowleft,
            margin: getMargin(left: 29, top: 22, bottom: 21),
            onTap: () => Get.back()),
        leadingWidth: 47,
      ),
      body: Obx(() {
        final notif = controller.notification.value;
        return Container(
          height: double.infinity,
          color: ColorConstant.indigo30019,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Color(int.parse("0xFF${notif.color}")),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: CustomImageView(
                            svgPath: ImageConstant.imgNotificationWhiteA700,
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          notif.title ?? '',
                          style: AppStyle.txtPoppinsBold16Black900,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text(
                    notif.message ?? '',
                    style: AppStyle.txtPoppinsRegular14,
                    textAlign: TextAlign.left,
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
