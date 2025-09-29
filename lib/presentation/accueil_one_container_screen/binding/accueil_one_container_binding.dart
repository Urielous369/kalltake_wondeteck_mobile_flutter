import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/controller/accueil_controller.dart';
import 'package:zpickup_mobile/presentation/cart_screen/controller/cart_controller.dart';
import 'package:zpickup_mobile/presentation/marketplace_screen/controller/marketplace_controller.dart';
import 'package:zpickup_mobile/presentation/notifications_screen/controller/notifications_controller.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';
import 'package:zpickup_mobile/presentation/race_history_screen/controller/race_history_controller.dart';

import '../controller/accueil_one_container_controller.dart';
import 'package:get/get.dart';

class AccueilOneContainerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AccueilOneContainerController());
    Get.lazyPut(() => CartController(), fenix: true);
    Get.lazyPut(() => AccueilController(), fenix: true);
    Get.lazyPut(() => MarketplaceController(), fenix: true);
    Get.lazyPut(() => ProfilController(), fenix: true);
    Get.lazyPut(() => UserSessionServiceInjected());
    Get.lazyPut(() => RaceHistoryController(), fenix: true);
    Get.lazyPut(() => NotificationsController(), fenix: true);
  }
}
