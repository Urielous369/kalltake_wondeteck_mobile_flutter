import '../controller/share_position_controller.dart';
import 'package:get/get.dart';

class SharePositionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SharePositionController());
  }
}
