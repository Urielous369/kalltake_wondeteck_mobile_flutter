import 'package:get/get.dart';

import '../controllers/show_link_controller.dart';

class ShowLinkBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ShowLinkController>(
      () => ShowLinkController(),
    );
  }
}
