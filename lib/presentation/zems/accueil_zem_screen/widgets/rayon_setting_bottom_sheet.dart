import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/controller/accueil_zem_controller.dart';

class RadarSettingsBottomSheet extends GetView<AccueilZemController> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Sélectionner le rayon de recherche',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          Obx(() => Column(
                children: [
                  RadioListTile<String>(
                    title: Text('1 km'),
                    value: '1',
                    groupValue: controller.searchRadius.value,
                    onChanged: (value) {
                      controller.searchRadius.value = value!;
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('5 km'),
                    value: '5',
                    groupValue: controller.searchRadius.value,
                    onChanged: (value) {
                      controller.searchRadius.value = value!;
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('10 km'),
                    value: '10',
                    groupValue: controller.searchRadius.value,
                    onChanged: (value) {
                      controller.searchRadius.value = value!;
                    },
                  ),
                ],
              )),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              Get.back();
              await controller
                  .updateSearchRadius(controller.searchRadius.value);
            },
            child: Text('lbl_valider'.tr,
                style: TextStyle(color: ColorConstant.whiteA700)),
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorConstant.indigo300,
              minimumSize: Size(double.infinity, 50),
            ),
          ),
        ],
      ),
    );
  }
}
