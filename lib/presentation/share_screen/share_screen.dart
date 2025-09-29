import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/share_screen/controller/share_controller.dart';
import 'package:zpickup_mobile/presentation/share_screen/page/reffered_page.dart';
import 'package:zpickup_mobile/presentation/share_screen/widgets/cover%20image.dart';
import 'package:zpickup_mobile/presentation/share_screen/widgets/share_bottom_sheet.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

class ShareScreen extends GetWidget<ShareController> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: ColorConstant.indigo300,
      statusBarIconBrightness: Brightness.light,
    ));
    return SafeArea(
      child: Scaffold(
        body: Obx(() => controller.isLoading.value
            ? Center(
                child: CircularProgressIndicator(
                  color: ColorConstant.indigo300,
                ),
              )
            : Container(
                decoration: BoxDecoration(
                  color: ColorConstant.indigo30019,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          CoverImage(),
                          Positioned(
                            left: 20,
                            top: 8,
                            child: Container(
                              height: 40,
                              width: 40,
                              decoration: BoxDecoration(
                                color: ColorConstant.whiteA700,
                                borderRadius: BorderRadius.circular(50),
                                boxShadow: [
                                  BoxShadow(
                                    color: ColorConstant.black900
                                        .withOpacity(0.25),
                                    blurRadius: 10,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: IconButton(
                                  onPressed: () {
                                    Get.back();
                                  },
                                  icon: Icon(Icons.arrow_back_ios_new_rounded,
                                      color: ColorConstant.black900, size: 20)),
                            ),
                          ),
                          /* Positioned(
                            right: 20,
                            top: 8,
                            child: Container(
                              height: 40,
                              width: 40,
                              decoration: BoxDecoration(
                                color: ColorConstant.whiteA700,
                                borderRadius: BorderRadius.circular(50),
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                        ColorConstant.black900.withOpacity(0.1),
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: IconButton(
                                  onPressed: () {
                                    Get.back();
                                  },
                                  icon: Icon(Icons.help_outline_rounded,
                                      color: ColorConstant.black900, size: 20)),
                            ),
                          ), */
                        ],
                      ),
                      SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10.0, vertical: 10.0),
                              decoration: BoxDecoration(
                                color: ColorConstant.whiteA700,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                        ColorConstant.black900.withOpacity(0.1),
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(Icons.people_outline_rounded,
                                                  color: ColorConstant.gray500,
                                                  size: 18),
                                              SizedBox(width: 4),
                                              Text('Filleul(s)',
                                                  style: TextStyle(
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: ColorConstant
                                                          .gray500)),
                                            ],
                                          ),
                                          Obx(() => Text(
                                              controller.referralDetails
                                                      .value['totalReferred']
                                                      ?.toString() ??
                                                  '0',
                                              style: TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                  color:
                                                      ColorConstant.indigo300)))
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(Icons.attach_money_sharp,
                                                  color: ColorConstant.gray500,
                                                  size: 18),
                                              Text('Gains de parrainage',
                                                  style: TextStyle(
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: ColorConstant
                                                          .gray500)),
                                            ],
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                left: 6.0),
                                            child: Obx(() => Text(
                                                "${controller.referralDetails.value['totalBonus'].toString()} XOF",
                                                style: TextStyle(
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.bold,
                                                    color: ColorConstant
                                                        .indigo300))),
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('Consulter la liste des filleuls',
                                          style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.normal,
                                              color: ColorConstant.gray500)),
                                      /* CustomButton(
                                        height: 20,
                                        width: size.width * 0.25,
                                        text: "Voir la liste",
                                        margin: getMargin(
                                          top: 26,
                                          bottom: 5,
                                        ),
                                        variant:
                                            ButtonVariant.OutlineBlueGrey800,
                                        fontStyle:
                                            ButtonFontStyle.PoppinsBold16White,
                                        alignment: Alignment.center,
                                        onTap: () =>
                                            Get.to(() => ReferredPage()),
                                      ), */
                                      TextButton(
                                        onPressed: () =>
                                            Get.to(() => ReferredPage()),
                                        child: Text('Voir la liste',
                                            style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold,
                                                color:
                                                    ColorConstant.indigo300)),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10.0, vertical: 10.0),
                              decoration: BoxDecoration(
                                color: ColorConstant.whiteA700,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                        ColorConstant.black900.withOpacity(0.1),
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        height: 30,
                                        width: 30,
                                        decoration: BoxDecoration(
                                          color: ColorConstant.indigo300,
                                          borderRadius:
                                              BorderRadius.circular(50),
                                        ),
                                        child: Icon(Icons.share_outlined,
                                            color: ColorConstant.whiteA700,
                                            size: 18),
                                      ),
                                      SizedBox(width: 10),
                                      Column(
                                        children: [
                                          Obx(() => Text(
                                              controller.step_1.value,
                                              style: TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.bold,
                                                  color:
                                                      ColorConstant.gray500))),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        margin: EdgeInsets.only(left: 13.5),
                                        width: 1.5,
                                        height: 45,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          color: ColorConstant.indigo300,
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(left: 25),
                                        width: getHorizontalSize(300.00),
                                        child: Obx(() => Text(
                                            controller.description_1.value,
                                            style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.normal,
                                                color: ColorConstant.gray500))),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        height: 30,
                                        width: 30,
                                        decoration: BoxDecoration(
                                          color: ColorConstant.indigo300,
                                          borderRadius:
                                              BorderRadius.circular(50),
                                        ),
                                        child: Icon(
                                            Icons.person_add_alt_1_outlined,
                                            color: ColorConstant.whiteA700,
                                            size: 18),
                                      ),
                                      SizedBox(width: 10),
                                      Column(
                                        children: [
                                          Obx(() => Text(
                                              controller.step_2.value,
                                              style: TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.bold,
                                                  color:
                                                      ColorConstant.gray500))),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        margin: EdgeInsets.only(left: 13.5),
                                        width: 1.5,
                                        height: 70,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          color: ColorConstant.indigo300,
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(left: 25),
                                        width: getHorizontalSize(300.00),
                                        child: Obx(() => Text(
                                            controller.description_2.value,
                                            style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.normal,
                                                color: ColorConstant.gray500))),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        height: 30,
                                        width: 30,
                                        decoration: BoxDecoration(
                                          color: ColorConstant.indigo300,
                                          borderRadius:
                                              BorderRadius.circular(50),
                                        ),
                                        child: Icon(Icons.money_rounded,
                                            color: ColorConstant.whiteA700,
                                            size: 18),
                                      ),
                                      SizedBox(width: 10),
                                      Column(
                                        children: [
                                          Container(
                                            width: getHorizontalSize(300.00),
                                            child: Obx(
                                              () => Text(
                                                controller.step_3.value,
                                                style: TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.bold,
                                                    color:
                                                        ColorConstant.gray500),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                  Container(
                                    margin: EdgeInsets.only(left: 13.5),
                                    width: 1.5,
                                    height: 25,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: ColorConstant.indigo300,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        height: 30,
                                        width: 30,
                                        decoration: BoxDecoration(
                                          color: ColorConstant.indigo300,
                                          borderRadius:
                                              BorderRadius.circular(50),
                                        ),
                                        child: Icon(Icons.credit_card,
                                            color: ColorConstant.whiteA700,
                                            size: 18),
                                      ),
                                      SizedBox(width: 10),
                                      Column(
                                        children: [
                                          Container(
                                            width: getHorizontalSize(300.00),
                                            child: Obx(() => Text(
                                                controller.step_4.value,
                                                style: TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.bold,
                                                    color: ColorConstant
                                                        .gray500))),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(height: 15),
                    ],
                  ),
                ),
              )),
        bottomNavigationBar: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          color: ColorConstant.whiteA700,
          child: CustomButton(
            height: 50,
            width: size.width * 0.8,
            text: 'Inviter',
            onTap: () async {
              // Ajout de async
              await Get.bottomSheet(
                ShareBottomSheet(),
                isScrollControlled: true,
                isDismissible: true,
              );
            },
          ),
        ),
      ),
    );
  }
}
