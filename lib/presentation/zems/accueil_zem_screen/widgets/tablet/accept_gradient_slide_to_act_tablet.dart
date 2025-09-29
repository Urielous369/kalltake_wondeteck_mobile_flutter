import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:gradient_slide_to_act/gradient_slide_to_act.dart';
import 'package:intram_sdk_flutter/core/size_utils.dart';
import 'package:zpickup_mobile/core/utils/responsive_layout.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/controller/accueil_zem_controller.dart';

class AcceptGradientSlideToActTablet extends StatelessWidget {
  const AcceptGradientSlideToActTablet({
    Key? key,
    required this.controller,
  }) : super(key: key);

  final AccueilZemController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          right: ResponsiveLayout.isLandscape(context)
              ? getHorizontalSize(190)
              : getHorizontalSize(65)),
      child: GradientSlideToAct(
        text: "lbl_slide_to_start".tr,
        textStyle: TextStyle(color: Colors.white, fontSize: 15),
        backgroundColor: Color(0Xff282C7D),
        onSubmit: () async {
          controller.loading.value = true;
          try {
            await controller
                .requireCodePinToStart(controller.availableRaceInfos.value);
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
      ),
    );
  }
}
