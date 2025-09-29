import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:qr_flutter/qr_flutter.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/controller/accueil_controller.dart';
import 'package:zpickup_mobile/routes/app_routes.dart';

class QRCodeEndBottomSheet extends StatefulWidget {
  final String qrData;

  QRCodeEndBottomSheet({required this.qrData});

  @override
  State<QRCodeEndBottomSheet> createState() => _QRCodeEndBottomSheetState();
}

class _QRCodeEndBottomSheetState extends State<QRCodeEndBottomSheet> {
  final AccueilController controller = Get.put(AccueilController());

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * 0.45,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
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
          QrImageView(
            data: widget.qrData,  // Utilisation de qrData pour générer le QR code
            version: QrVersions.auto,
            size: 220.0,
          ),
          SizedBox(height: Get.height * 0.05),
          RoundedLoadingButton(
            controller: controller.btnController,
            onPressed: () {
              Get.offAllNamed(AppRoutes.accueilScreen);
              controller.btnController.stop();
            },
            child: Text(
              'lbl_text_fermer'.tr,
              style: TextStyle(color: Colors.white, fontSize: 15.0, fontWeight: FontWeight.w900),
            ),
            color: ColorConstant.red400,
          )
        ],
      ),
    );
  }
}
