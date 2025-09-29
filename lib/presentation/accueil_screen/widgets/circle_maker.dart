import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/widgets/circle_maker_painter.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/controller/accueil_zem_controller.dart';

class CircleMarker extends StatelessWidget {
  final String text;
  final AccueilZemController controller_race = Get.put(AccueilZemController());
  final userSessionService = Get.find<UserSessionServiceInjected>();

  CircleMarker({required this.text});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isAccepted =
          controller_race.availableRaceInfos.value['status'] == "accepted";
      return CustomPaint(
        painter: CircleMarkerPainter(
            text: text,
            isAccepted: isAccepted,
            userSessionService: userSessionService),
        size: Size(48, 48), // Taille du cercle
      );
    });
  }
}
