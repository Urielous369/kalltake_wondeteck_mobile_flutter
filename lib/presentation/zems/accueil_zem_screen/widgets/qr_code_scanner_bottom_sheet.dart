import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/controller/accueil_zem_controller.dart';

import '../../../../core/utils/size_utils.dart';

class QRCodeScannerBottomSheet extends StatefulWidget {
  final Function(String) onQRCodeScanned;

  QRCodeScannerBottomSheet({required this.onQRCodeScanned});

  @override
  State<QRCodeScannerBottomSheet> createState() => _QRCodeScannerBottomSheetState();
}

class _QRCodeScannerBottomSheetState extends State<QRCodeScannerBottomSheet> {
  MobileScannerController cameraController = MobileScannerController();
  bool hasScanned = false;
  final AccueilZemController controller = Get.put(AccueilZemController());

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * 0.45,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView(
        child: Column(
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
                  'Scanner le code QR',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.all(20),
              width: 280,
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ColorConstant.indigo300, width: 2,),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: MobileScanner(
                  controller: cameraController,
                  onDetect: (capture) {
                    if (!hasScanned && capture.barcodes.isNotEmpty) {
                      final String? code = capture.barcodes.first.rawValue;
                      if (code != null) {
                        hasScanned = true;
                        cameraController.stop();
                        widget.onQRCodeScanned(code);
                        Get.back();
                      }
                    }
                  },
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  RoundedLoadingButton(
                    controller: controller.btnController,
                    width: size.width * 0.4,
                    height: getSize(50),
                    onPressed: () {
                      Get.back();
                    },
                    child: Text(
                      'Annuler',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 12.0,
                          fontWeight: FontWeight.w900),
                    ),
                    color: ColorConstant.red400,
                    borderRadius: 10,
                  ),
                  RoundedLoadingButton(
                    width: size.width * 0.4,
                    height: getSize(50),
                    child: Icon(Icons.flash_on),
                    controller: controller.btnController,
                    onPressed: () {
                      cameraController.toggleTorch();
                      controller.btnController.stop();
                    },
                    color: ColorConstant.indigo300,
                    borderRadius: 10,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }
}