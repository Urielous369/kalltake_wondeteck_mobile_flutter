import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:gradient_slide_to_act/gradient_slide_to_act.dart';
import 'package:zpickup_mobile/core/utils/responsive_layout.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/controller/accueil_zem_controller.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/widgets/race_detail_bottom_sheet_page.dart';

class PendingGradientSlideToActTablet extends StatelessWidget {
  const PendingGradientSlideToActTablet
      ({
    Key? key,
    required this.controller,
    required this.widget,
  }) : super(key: key);

  final AccueilZemController controller;
  final RaceDetailBottomSheetPage widget;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          right: ResponsiveLayout.isLandscape(context)
              ? getHorizontalSize(190)
              : getHorizontalSize(65)),
      child: GradientSlideToAct(
        text: "lbl_accepted_race_title".tr,
        textStyle: TextStyle(color: Colors.white, fontSize: 15),
        backgroundColor: Color(0Xff7fa140),
        onSubmit: () async {
          controller.loading.value = true;
          try {
            bool result = await controller
                .acceptRace(controller.availableRaceInfos.value);
            if (result) {
              widget.onDataSend({"race": "accepted"});
            }
            controller.loading.value = false;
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