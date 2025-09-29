
import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/sign_out_bottomsheet/controller/sign_out_bottom_sheet_controller.dart';

class SignOutBottomSheetBinging extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => SignOutBottomSheetController());
  }

}