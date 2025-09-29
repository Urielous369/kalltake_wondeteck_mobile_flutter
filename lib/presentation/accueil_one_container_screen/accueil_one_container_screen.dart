import 'package:zpickup_mobile/presentation/accueil_screen/accueil_screen.dart';
import 'package:zpickup_mobile/presentation/marketplace_screen/marketplace_screen.dart';
import 'package:zpickup_mobile/presentation/profil_screen/profil_screen.dart';
import 'package:zpickup_mobile/presentation/race_history_screen/race_history_screen.dart';

import 'controller/accueil_one_container_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/custom_bottom_bar.dart';

class AccueilOneContainerScreen
    extends GetWidget<AccueilOneContainerController> {
  //final globalFunction = Get.find<GlobalFunction>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: Obx(() => getCurrentWidget(controller.type.value)),
        bottomNavigationBar:
            CustomBottomBar(onChanged: (BottomBarEnum type) {
          controller.type.value = type;
        }));
  }

  Widget getCurrentWidget(BottomBarEnum type) {
    switch (type) {
      case BottomBarEnum.Accueil:
        return AccueilScreen();
      case BottomBarEnum.Story:
        return RaceHistoryScreen();
      case BottomBarEnum.Profil:
        return ProfilScreen();
      default:
        return DefaultWidget();
    }

  }
}
