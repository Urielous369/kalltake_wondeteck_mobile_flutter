import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/view_documents_screen/controllers/view_documents_controller.dart';

class ViewDocumentsBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ViewDocumentsController());
  }
}