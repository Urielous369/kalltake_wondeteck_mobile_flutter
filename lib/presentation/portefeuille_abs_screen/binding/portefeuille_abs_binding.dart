import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/portefeuille_abs_screen/controller/portefeuille_abs_controller.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';

class AbsWalletBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfilController());
    Get.lazyPut(() => AbsWalletController());
  }
}