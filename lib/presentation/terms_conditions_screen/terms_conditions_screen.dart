import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/presentation/privacy_policy_screen/controller/privacy_policy_controller.dart';
import 'package:zpickup_mobile/presentation/terms_conditions_screen/controller/terms_conditions_controller.dart';

class TermsConditionScreen extends GetWidget<TermsConditionsController> {
  const TermsConditionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorConstant.indigo300,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios,
              size: 20, color: ColorConstant.whiteA700),
          onPressed: () => Get.back(),
        ),
        centerTitle: true,
        title: Obx(() => HtmlWidget(
              controller.termsConditions['title'] ??
                  'Termes et conditions d\'utilisation',
              textStyle: TextStyle(
                color: ColorConstant.whiteA700,
                fontSize: 20,
                fontWeight: FontWeight.normal,
              ),
            )),
      ),
      body: Obx(
        () => controller.isLoading.value
            ? Center(child: CircularProgressIndicator(color: ColorConstant.indigo300,))
            : SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: HtmlWidget(
                  controller.termsConditions['description'] ?? '',
                  customStylesBuilder: (element) {
                    if (element.localName == 'h2') {
                      return {
                        'color': ColorConstant.indigo300.toString(),
                        'font-size': '18px',
                        'font-weight': 'bold',
                        'margin-top': '16px',
                        'margin-bottom': '8px',
                      };
                    }
                    if (element.localName == 'p') {
                      return {
                        'color': '#000000DE',
                        'font-size': '14px',
                        'margin-bottom': '12px',
                      };
                    }
                    return null;
                  },
                  renderMode: RenderMode.column,
                  textStyle: TextStyle(
                    color: Colors.black87,
                    fontSize: 14,
                  ),
                ),
              ),
      ),
    );
  }
}
