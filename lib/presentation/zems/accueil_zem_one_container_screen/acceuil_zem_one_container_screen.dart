import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/cart_screen/cart_screen.dart';
import 'package:zpickup_mobile/presentation/profil_screen/profil_screen.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_one_container_screen/controller/accueil_zem_one_container_controller.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/acceuil_zem_screen.dart';
import 'package:zpickup_mobile/presentation/zems/zem_race_history_screen/zem_race_history_screen.dart';
import 'package:zpickup_mobile/widgets/zem_custom_bottom_bar.dart';



class AccueilZemOneContainerScreen
    extends GetWidget<AccueilZemOneContainerController> {
  //final globalFunction = Get.find<GlobalFunction>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: Obx(() => getCurrentWidget(controller.type.value)),
        bottomNavigationBar:
        ZemCustomBottomBar(onChanged: (ZemBottomBarEnum type) {
          controller.type.value = type;
        }));
  }

  Widget getCurrentWidget(ZemBottomBarEnum type) {
    switch (type) {
      case ZemBottomBarEnum.AccueilZem:
        return AcceuilZemScreen();
      case ZemBottomBarEnum.Story:
        return ZemRaceHistoryScreen();
      case ZemBottomBarEnum.Profil:
        return ProfilScreen();
      default:
        return DefaultWidget();
    }

  }
}