import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/view_documents_screen/controllers/view_documents_controller.dart';
import 'package:zpickup_mobile/presentation/view_documents_screen/model/view_documents_model.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';

class ViewDocumentsScreen extends GetWidget<ViewDocumentsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        title: AppbarTitle(text: "lbl_view_documents".tr),
        backgroundColor: ColorConstant.indigo30019,
        elevation: 0,
        centerTitle: true,
        leading: AppbarImage(
            height: getVerticalSize(12.00),
            width: getHorizontalSize(18.00),
            svgPath: ImageConstant.imgArrowleft,
            margin: getMargin(left: 29, top: 22, bottom: 21),
            onTap: onTapArrowleft17),
        leadingWidth: 47,
      ),
      body: Container(
          height: double.infinity,
          color: ColorConstant.indigo30019,
          child: Obx(() => ListView.builder(
                itemCount: controller.documents.length,
                padding: EdgeInsets.all(16),
                itemBuilder: (context, index) {
                  final doc = controller.documents[index];
                  return Card(
                    margin: EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      onTap: () => _showFullScreenImage(context, doc),
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                doc.title,
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ),
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey[300]!),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                    "$originUrl${doc.imagePath}",
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stacktrace) {
                                  return Icon(Icons.error);
                                }),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ))),
    );
  }

  void _showFullScreenImage(BuildContext context, ViewDocumentsModel doc) {
    Get.to(() => Scaffold(
          appBar: AppBar(
            backgroundColor: ColorConstant.indigo30019,
            title: Text(doc.title),
            leading: IconButton(
              onPressed: () => Get.back(),
              icon: Icon(Icons.arrow_back),
            ),
          ),
          body: Container(
            height: double.infinity,
            color: ColorConstant.indigo30019,
            child: Center(
              child: InteractiveViewer(
                panEnabled: true,
                boundaryMargin: EdgeInsets.all(12),
                minScale: 0.5,
                maxScale: 4,
                child: Image.network(
                  "$originUrl${doc.imagePath}",
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Icon(Icons.error),
                    );
                  },
                ),
              ),
            ),
          ),
        ));
  }

  onTapArrowleft17() {
    Get.back();
  }
}
