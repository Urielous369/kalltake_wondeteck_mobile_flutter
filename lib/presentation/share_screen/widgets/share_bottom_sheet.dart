import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';

class ShareBottomSheet extends GetView<ProfilController> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height * 0.40,
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Text(
            'lbl_share_referal_code'.tr,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          Text(
            'lbl_your_referal_code_is'.tr,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          Obx(() {
            return Text(
              "${controller.userProfil.value["sponsorship_code"]}",
              style: TextStyle(
                fontSize: 16,
                color: ColorConstant.indigo300,
                fontWeight: FontWeight.normal,
              ),
            );
          }),
          SizedBox(height: 20),
          GestureDetector(
            onTap: () async {
              await Clipboard.setData(ClipboardData(
                  text: controller.userProfil.value["sponsorship_code"]));

              Get.back();

              appSnackBar('success', 'lbl_copy_success'.tr,
                  'lbl_referal_link_copied'.tr);
            },
            child: Container(
              height: 40,
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: ColorConstant.indigo3004c,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: ColorConstant.indigo300,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.copy,
                    size: 18,
                    color: ColorConstant.indigo300,
                  ),
                  SizedBox(width: 5),
                  Text(
                    'lbl_copy'.tr,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: ColorConstant.indigo300,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          GestureDetector(
            onTap: () async {
              String message = "Hello !\n"
                  "Inscris-toi sur KallTake avec mon code ${controller.userProfil.value["sponsorship_code"]} "
                  "et profite d’avantages exclusifs dès maintenant."
                  "Essaie, tu vas adorer !"
                  "\n\n\n"
              "Retrouve KallTake sur playstore ici 👉👉👉 https://play.google.com/store/apps/details?id=com.wonderteck.zpickup&pcampaignid=web_share\n\n\n\n";
              "AVEC KALLTAKE, BOUGEZ MIEUX, GAGNEZ PLUS !";

              String url = Platform.isAndroid
                  ? "https://wa.me/?text=${Uri.encodeComponent(message)}"
                  : "https://api.whatsapp.com/send?text=${Uri.encodeComponent(message)}";

              final uri = Uri.parse(url);
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              } else {
                appSnackBar('error', 'msg_title'.tr, 'cannot_open_whatsapp'.tr);
              }
            },
            child: Container(
              height: 40,
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: ColorConstant.indigo300,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: ColorConstant.indigo300,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FaIcon(
                    FontAwesomeIcons.whatsapp,
                    size: 18,
                    color: ColorConstant.whiteA700,
                  ),
                  SizedBox(width: 5),
                  Text(
                    'Whatsapp',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: ColorConstant.whiteA700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
