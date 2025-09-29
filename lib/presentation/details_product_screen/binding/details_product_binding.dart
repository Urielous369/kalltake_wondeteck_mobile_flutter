import '../controller/details_product_controller.dart';
import 'package:get/get.dart';

class DetailsProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DetailsProductController());
  }
}
