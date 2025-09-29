import 'package:get/get.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/presentation/cart_screen/controller/cart_controller.dart';
import 'package:zpickup_mobile/presentation/marketplace_screen/controller/marketplace_controller.dart';
import 'package:zpickup_mobile/presentation/notifications_screen/controller/notifications_controller.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_one_container_screen/controller/accueil_zem_one_container_controller.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/controller/accueil_zem_controller.dart';
import 'package:zpickup_mobile/presentation/zems/zem_race_history_screen/controller/zem_race_history_controller.dart';

class AccueilZemOneContainerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AccueilZemOneContainerController());
    Get.lazyPut(() => CartController());
    Get.lazyPut(() => AccueilZemController());
    Get.lazyPut(() => MarketplaceController());
    Get.lazyPut(() => ProfilController());
    Get.lazyPut(() => UserSessionServiceInjected());
    Get.lazyPut(() => ZemRaceHistoryController());
    Get.lazyPut(() => NotificationsController());
  }
}