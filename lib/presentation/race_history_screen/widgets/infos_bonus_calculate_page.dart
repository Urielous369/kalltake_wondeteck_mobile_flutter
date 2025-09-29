import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/presentation/race_history_screen/controller/race_history_controller.dart';

class InfosBonusCalculatePage extends GetView<RaceHistoryController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorConstant.indigo300,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios,
              size: 20, color: ColorConstant.whiteA700),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        centerTitle: true,
        title: Text(
          'Bonus',
          style: TextStyle(
              color: ColorConstant.whiteA700,
              fontSize: 20,
              fontWeight: FontWeight.normal),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: ColorConstant.indigo30019,
        child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Wrap(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() => Text(controller.faq_bonus.value['title'],
                        textAlign: TextAlign.justify,
                        style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 15,
                            fontWeight: FontWeight.bold))),
                    SizedBox(height: 20),
                    Obx(() => Text(controller.faq_bonus.value['description'],
                        textAlign: TextAlign.justify,
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.normal,
                            fontFamily: 'Poppins',
                            fontStyle: FontStyle.italic,
                            color: ColorConstant.gray500))),
                  ],
                ),
              ],
            )),
      ),
    );
  }
}
