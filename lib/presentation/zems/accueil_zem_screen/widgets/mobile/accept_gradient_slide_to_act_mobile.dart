import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:gradient_slide_to_act/gradient_slide_to_act.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/controller/accueil_zem_controller.dart';

class AcceptGradientSlideToActMobile extends StatelessWidget {
  const AcceptGradientSlideToActMobile({
    Key? key,
    required this.controller,
  }) : super(key: key);

  final AccueilZemController controller;

  @override
  Widget build(BuildContext context) {
    return GradientSlideToAct(
      text: "lbl_slide_to_start".tr,
      textStyle: TextStyle(color: Colors.white, fontSize: 15),
      backgroundColor: Color(0Xff282C7D),
      onSubmit: () async {
        controller.loading.value = true;
        try {
          await controller.requireCodePinToStart(
              controller.availableRaceInfos.value);
        } catch (e) {
          controller.loading.value = false;
        }
      },
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xd3796ce7),
          Color(0xffffffff),
        ],
      ),
    );
  }
}
