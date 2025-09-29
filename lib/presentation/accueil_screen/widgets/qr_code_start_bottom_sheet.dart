import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:qr_flutter/qr_flutter.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/controller/accueil_controller.dart';
import 'package:zpickup_mobile/routes/app_routes.dart';

class QRCodeStartBottomSheet extends StatefulWidget {
  final String qrData;
  final String racePinCodeData;

  QRCodeStartBottomSheet({required this.qrData, required this.racePinCodeData});

  @override
  State<QRCodeStartBottomSheet> createState() => _QRCodeStartBottomSheetState();
}

class _QRCodeStartBottomSheetState extends State<QRCodeStartBottomSheet> {
  final AccueilController controller = Get.put(AccueilController());

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * 0.5,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: Get.height * 0.05,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: ColorConstant.indigo300,
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(12),
                      topLeft: Radius.circular(12))),
              child: Center(
                child: Text(
                  'lbl_text_scanner_code_qr'.tr,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: Get.height * 0.04),
            Text(
              "CODE PIN DE LA COURSE: ${widget.racePinCodeData}",
              style: TextStyle(
                  color: ColorConstant.indigo300,
                  fontFamily: 'Poppins',
                  fontSize: 18,
                  fontWeight: FontWeight.w800),
            ),
            SizedBox(height: Get.height * 0.02),
            QrImageView(
              data: widget.qrData,
              version: QrVersions.auto,
              size: 220.0,
            ),
            SizedBox(height: Get.height * 0.05),
            RoundedLoadingButton(
              controller: controller.btnController,
              onPressed: () {
                Get.back();
              },
              child: Text(
                'lbl_text_fermer'.tr,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 12.0,
                    fontWeight: FontWeight.w900),
              ),
              color: ColorConstant.red400,
            )
          ],
        ),
      ),
    );
  }
}
