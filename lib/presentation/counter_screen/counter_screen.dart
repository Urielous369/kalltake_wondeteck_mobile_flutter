import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/image_constant.dart';
import 'package:zpickup_mobile/core/utils/responsive_layout.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/counter_screen/controller/counter_controller.dart';
import 'package:zpickup_mobile/theme/app_decoration.dart';
import 'package:zpickup_mobile/theme/app_style.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/app_bar/custom_app_bar.dart';
import 'package:zpickup_mobile/widgets/custom_image_view.dart';
import 'package:zpickup_mobile/widgets/custom_text_form_field.dart';

class CounterScreen extends StatelessWidget {
  CounterController countercontroller = Get.put(CounterController());

  // Fonction pour formater la date
  String getFormattedDate(String createdAt) {
    // Initialize French localization data
    initializeDateFormatting('fr_FR');

    DateTime dateTime = DateTime.parse(createdAt).toLocal();
    return DateFormat('EEE. dd MMM yyyy', 'fr_FR').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    final CounterController controller = Get.find();

    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        title: AppbarTitle(text: 'lbl_text_mon_compteur'.tr),
        backgroundColor: ColorConstant.indigo30019,
        elevation: 0,
        centerTitle: true,
        leading: AppbarImage(
            height: getVerticalSize(12.00),
            width: getHorizontalSize(18.00),
            svgPath: ImageConstant.imgArrowleft,
            margin: getMargin(left: 29, top: 22, bottom: 21),
            onTap: onTapArrowleft14),
        leadingWidth: 47,
      ),
      body: Obx(
        () {
          if (controller.loading.value) {
            return Container(
              height: double.infinity,
              color: ColorConstant.indigo30019,
              child: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
          return Container(
            color: ColorConstant.indigo30019,
            child: RefreshIndicator(
              onRefresh: controller.getZemCounterInfo,
              child: Column(
                children: [
                  Column(
                    children: [
                      SizedBox(
                        height: height * 0.03,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25.0),
                        child: Stack(
                          children: [
                            Container(
                              height: ResponsiveLayout.isLandscape(context)
                                  ? height * 0.24
                                  : height * 0.20,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey,
                                    offset: Offset(0, 8),
                                    blurRadius: 8.0,
                                  )
                                ],
                              ),
                              child: Stack(
                                children: [
                                  Center(
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height: height * 0.03,
                                        ),
                                        Text(
                                          "lbl_solde".tr,
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500),
                                        ),
                                        SizedBox(
                                          height: height * 0.01,
                                        ),
                                        Obx(
                                          () => controller.counterInfos.value[
                                                      'current_balance_km'] !=
                                                  null
                                              ? Text(
                                                  "${formatNumber(controller.counterInfos.value['current_balance_km'] ?? 0, 2)} Km",
                                                  style: TextStyle(
                                                      color: ColorConstant
                                                          .indigo300,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      fontSize: 25.0),
                                                )
                                              : SizedBox(),
                                        ),
                                        SizedBox(
                                          height: height * 0.005,
                                        ),
                                        Obx(
                                          () => controller.counterInfos.value[
                                                          'current_balance_abs_km'] !=
                                                      null &&
                                                  controller.counterInfos.value[
                                                          'current_balance_abs_km'] !=
                                                      0
                                              ? Text(
                                                  "Kilomètres ambassadeur gratuit: ${formatNumber(controller.counterInfos.value['current_balance_abs_km'] ?? 0, 2)} Km",
                                                  style: TextStyle(
                                                      color: ColorConstant
                                                          .orange600,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      fontSize: 15.0),
                                                )
                                              : SizedBox(),
                                        ),
                                        SizedBox(
                                          height: height * 0.005,
                                        ),
                                        Obx(() => controller.counterInfos.value[
                                                    'total_km_traveled'] !=
                                                null
                                            ? Text(
                                                "lbl_km_parc".tr +
                                                    " " +
                                                    " : ${formatNumber(controller.counterInfos.value['total_km_traveled'] ?? 0, 2)} Km",
                                                style: TextStyle(
                                                    color:
                                                        ColorConstant.teal500,
                                                    fontWeight: FontWeight.w800,
                                                    fontSize: 12.0),
                                              )
                                            : SizedBox()),
                                        SizedBox(
                                          height: height * 0.037,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Positioned(
                                      right: 5,
                                      child: InkWell(
                                        child: Container(
                                          margin: const EdgeInsets.all(15.0),
                                          padding: const EdgeInsets.all(3.0),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: ColorConstant.indigo300),
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(10.0)),
                                          ),
                                          child: Icon(
                                            Icons.add,
                                            color: Colors.black,
                                          ),
                                        ),
                                        onTap: () {
                                          buyKmWayChoice(context);
                                        },
                                      ))
                                ],
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Container(
                                width: double.infinity,
                                height: 6,
                                decoration: BoxDecoration(
                                    color: ColorConstant.indigo300,
                                    borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(12),
                                        bottomRight: Radius.circular(12))),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                  // Listview.builder
                  Expanded(
                    child: Obx(() {
                      if (controller.loading.value) {
                        return Center(
                          child: CircularProgressIndicator(),
                        );
                      }

                      final counterData = controller.counterDatas.value;
                      final histories = counterData["histories"];

                      if (counterData.isEmpty ||
                          histories == null ||
                          histories.length == 0) {
                        return Container(
                          height: double.infinity,
                          color: ColorConstant.indigo30019,
                          child: RefreshIndicator(
                            onRefresh: controller.getCounterHistory,
                            child: Center(
                              child: Text("lbl_empty_transaction".tr),
                            ),
                          ),
                        );
                      }
                      return ListView.builder(
                        itemCount: histories.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 2.0, vertical: 5.0),
                            child: RefreshIndicator(
                              onRefresh: controller.getCounterHistory,
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20.0),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${getFormattedDateTime(histories[index]["created_at"])}',
                                      textAlign: TextAlign.start,
                                      style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w400),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: size.width * 0.65,
                                          child: Row(
                                            children: [
                                              CustomImageView(
                                                svgPath: counterType(histories[
                                                        index]
                                                    ['counter_type'])['icon'],
                                              ),
                                              SizedBox(
                                                width: width * 0.025,
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "${counterType(histories[index]['counter_type'])['libel']}"
                                                        .tr,
                                                    style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w700),
                                                  ),
                                                  Text(
                                                    histories[index]
                                                        ['reference'],
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: Colors.grey),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          width: 1,
                                        ),
                                        Text(
                                          " ${counterType(histories[index]['counter_type'])['signe']} ${formatNumber(histories[index]["value"], 2)} km",
                                          style: TextStyle(
                                              color: counterType(histories[
                                                      index]
                                                  ['counter_type'])['color'],
                                              fontSize: 16,
                                              fontWeight: FontWeight.w800),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Divider(
                                      color: Colors.grey,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  counterType(type) {
    switch (type) {
      case "output":
        return {
          "libel": "lbl_course",
          "signe": "-",
          "icon": ImageConstant.imgArrowupIndigo300,
          "color": ColorConstant.indigo300
        };

      case "input":
        return {
          "libel": "lbl_recharge",
          "signe": "+",
          "icon": ImageConstant.imgArrowdownTeal500,
          "color": ColorConstant.teal500
        };
    }
    return {
      "libel": "lbl_course",
      "signe": "-",
      "icon": ImageConstant.imgArrowupIndigo300,
      "color": ColorConstant.red400
    };
  }

  buyKmWayChoice(context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: MediaQuery.of(context).viewInsets,
        child: Container(
          height: size.height * 0.3,
          child: Padding(
            padding: EdgeInsets.only(top: 20, right: 20, left: 20, bottom: 10),
            child: Form(
              key: countercontroller.formKey,
              child: Column(
                children: [
                  Text("lbl_recharge_counter_title".tr,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.left,
                      style: AppStyle.txtPoppinsBold14Red400.copyWith(
                          height: getVerticalSize(1.00), fontSize: 18)),
                  SizedBox(
                    height: 15,
                  ),
                  RoundedLoadingButton(
                    width: size.width * 0.8,
                    height: getSize(50),
                    child: Text("Depuis le portefeuille KallTake",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Poppins")),
                    controller: countercontroller.btnController,
                    onPressed: () {
                      Get.back();
                      bottomSheetBuyByWalletWay(context);
                    },
                    color: ColorConstant.indigo300,
                    borderRadius: 10,
                  ),
                  const SizedBox(height: 10), // Changé de width à height
                  RoundedLoadingButton(
                    width: size.width * 0.8,
                    height: getSize(50),
                    child: Text("Moyens de Paiement (Momo)",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Poppins")),
                    controller: countercontroller.btnController,
                    onPressed: () {
                      Navigator.pop(context);
                      bottomSheetInputKm(context);
                    },
                    color: ColorConstant.teal500,
                    borderRadius: 10,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  bottomSheetBuyByWalletWay(context) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true, // only work on showModalBottomSheet function
        builder: (context) => Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: Container(
                height: size.height * 0.4,
                child: Padding(
                  padding:
                      EdgeInsets.only(top: 20, right: 20, left: 20, bottom: 10),
                  child: Form(
                      key: countercontroller.formKey,
                      child: Column(
                        children: [
                          Text("lbl_recharge_counter_title".tr,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.left,
                              style: AppStyle.txtPoppinsBold14Red400.copyWith(
                                  height: getVerticalSize(1.00), fontSize: 18)),
                          SizedBox(
                            height: 15,
                          ),
                          Obx(() => Wrap(
                                spacing: 8.0, // gap between adjacent chips
                                runSpacing: 4.0,
                                runAlignment: WrapAlignment.center,
                                children: [
                                  Text("lbl_recharge_counter_infos".tr + ": ",
                                      overflow: TextOverflow.clip,
                                      textAlign: TextAlign.center,
                                      style: AppStyle.txtPoppinsRegular30
                                          .copyWith(
                                              height: getVerticalSize(1.00),
                                              fontSize: 18)),
                                  SizedBox(
                                    width: 12,
                                  ),
                                  Center(
                                    child: Text(
                                        (formatNumber(
                                                countercontroller.buy_km.value,
                                                2)) +
                                            " km",
                                        overflow: TextOverflow.clip,
                                        textAlign: TextAlign.center,
                                        style: AppStyle.txtPoppinsRegular30
                                            .copyWith(
                                                height: getVerticalSize(1.00),
                                                fontSize: 18,
                                                color: Colors.green,
                                                fontWeight: FontWeight.bold)),
                                  )
                                ],
                              )),
                          SizedBox(
                            height: 10,
                          ),
                          Padding(
                            padding: getPadding(
                              top: 15,
                            ),
                            child: CustomTextFormField(
                              width: 295,
                              controller: countercontroller.priceController,
                              textInputType: TextInputType.number,
                              hintText: "lbl_price_recharge".tr,
                              margin: getMargin(
                                left: 13,
                                top: 4,
                              ),
                              onChange: (value) {
                                countercontroller.findKmForPrice();
                              },
                              validator: (value) {
                                if (value!.isEmpty) {
                                  countercontroller.btnController.stop();
                                  return 'lbl_price_recharge_required'.tr;
                                } else {
                                  if (int.parse(value) < 12) {
                                    countercontroller.btnController.stop();
                                    return 'lbl_price_recharge_required2'.tr;
                                  }
                                }
                                return null;
                              },
                            ),
                          ),
                          Padding(
                            padding: getPadding(left: 30, right: 29, top: 25),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                RoundedLoadingButton(
                                  width: ResponsiveLayout.isLandscape(context)
                                      ? size.width * 0.3
                                      : size.width * 0.5,
                                  height: getSize(50),
                                  child: Text("lbl_recharger".tr,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: "Poppins")),
                                  controller: countercontroller.btnController,
                                  onPressed: () {
                                    if (countercontroller.formKey.currentState!
                                        .validate()) {
                                      countercontroller.rechargeCounterByWallet();
                                    }
                                  },
                                  color: ColorConstant.indigo300,
                                  borderRadius: 10,
                                ),
                              ],
                            ),
                          ),
                        ],
                      )),
                ),
              ),
            ));
  }

  bottomSheetInputKm(context) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true, // only work on showModalBottomSheet function
        builder: (context) => Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: Container(
                height: size.height * 0.4,
                child: Padding(
                  padding:
                      EdgeInsets.only(top: 20, right: 20, left: 20, bottom: 10),
                  child: Form(
                      key: countercontroller.formKey,
                      child: Column(
                        children: [
                          Text("lbl_recharge_counter_title".tr,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.left,
                              style: AppStyle.txtPoppinsBold14Red400.copyWith(
                                  height: getVerticalSize(1.00), fontSize: 18)),
                          SizedBox(
                            height: 15,
                          ),
                          Obx(() => Wrap(
                                spacing: 8.0, // gap between adjacent chips
                                runSpacing: 4.0,
                                runAlignment: WrapAlignment.center,
                                children: [
                                  Text("lbl_recharge_counter_infos".tr + ": ",
                                      overflow: TextOverflow.clip,
                                      textAlign: TextAlign.center,
                                      style: AppStyle.txtPoppinsRegular30
                                          .copyWith(
                                              height: getVerticalSize(1.00),
                                              fontSize: 18)),
                                  SizedBox(
                                    width: 12,
                                  ),
                                  Center(
                                    child: Text(
                                        (formatNumber(
                                                countercontroller.buy_km.value,
                                                2)) +
                                            " km",
                                        overflow: TextOverflow.clip,
                                        textAlign: TextAlign.center,
                                        style: AppStyle.txtPoppinsRegular30
                                            .copyWith(
                                                height: getVerticalSize(1.00),
                                                fontSize: 18,
                                                color: Colors.green,
                                                fontWeight: FontWeight.bold)),
                                  )
                                ],
                              )),
                          SizedBox(
                            height: 10,
                          ),
                          Padding(
                            padding: getPadding(
                              top: 15,
                            ),
                            child: CustomTextFormField(
                              width: 295,
                              controller: countercontroller.priceController,
                              textInputType: TextInputType.number,
                              hintText: "lbl_price_recharge".tr,
                              margin: getMargin(
                                left: 13,
                                top: 4,
                              ),
                              onChange: (value) {
                                countercontroller.findKmForPrice();
                              },
                              validator: (value) {
                                if (value!.isEmpty) {
                                  countercontroller.btnController.stop();
                                  return 'lbl_price_recharge_required'.tr;
                                } else {
                                  if (int.parse(value) < 12) {
                                    countercontroller.btnController.stop();
                                    return 'lbl_price_recharge_required2'.tr;
                                  }
                                }
                                return null;
                              },
                            ),
                          ),
                          Padding(
                            padding: getPadding(left: 30, right: 29, top: 25),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                RoundedLoadingButton(
                                  width: ResponsiveLayout.isLandscape(context)
                                      ? size.width * 0.3
                                      : size.width * 0.5,
                                  height: getSize(50),
                                  child: Text("lbl_recharger".tr,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: "Poppins")),
                                  controller: countercontroller.btnController,
                                  onPressed: () {
                                    if (countercontroller.formKey.currentState!
                                        .validate()) {
                                      countercontroller.initiatePayment(
                                          context,
                                          getValue(countercontroller
                                              .priceController.text));
                                    }
                                  },
                                  color: ColorConstant.indigo300,
                                  borderRadius: 10,
                                ),
                              ],
                            ),
                          ),
                        ],
                      )),
                ),
              ),
            ));
  }

  onTapArrowleft14() {
    Get.back();
  }
}
