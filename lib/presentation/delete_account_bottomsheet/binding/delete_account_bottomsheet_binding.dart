
import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/delete_account_bottomsheet/controller/delete_account_bottom_sheet_controller.dart';

class DeleteAccountBottomSheetBinging extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => DeleteAccountBottomSheetController());
  }

}