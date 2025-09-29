import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/portefeuille_screen/controller/portefeuille_controller.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';

class WalletBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfilController());
    Get.lazyPut(() => WalletController());
  }
}