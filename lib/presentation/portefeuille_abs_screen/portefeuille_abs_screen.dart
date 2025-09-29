import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/image_constant.dart';
import 'package:zpickup_mobile/core/utils/responsive_layout.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/portefeuille_abs_screen/controller/portefeuille_abs_controller.dart';
import 'package:zpickup_mobile/theme/app_style.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/custom_image_view.dart';
import 'package:zpickup_mobile/widgets/custom_text_form_field.dart';

class AbsWalletScreen extends GetWidget<AbsWalletController> {
  // Fonction pour formater la date
  String getFormattedDate(String createdAt) {
    // Initialize French localization data
    initializeDateFormatting('fr_FR');

    DateTime dateTime = DateTime.parse(createdAt).toLocal();
    return DateFormat('EEE. dd MMM yyyy', 'fr_FR').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    var wallet_history_list = controller.absWalletHistoryList;
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        title: AppbarTitle(text: 'msg_mon_portefeuille_abs'.tr),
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
      body: Obx(() {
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
            onRefresh: controller.loadPage,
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
                            height: ResponsiveLayout.isLandscape(context) ? height * 0.24 : height * 0.20,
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
                            child: Center(
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: height * 0.05,
                                  ),
                                  Text(
                                    "lbl_solde".tr,
                                    style:
                                        TextStyle(fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(
                                    height: height * 0.01,
                                  ),
                                  Obx(
                                    () => Text(
                                      "${formatNumber(controller.balanceAmount.value['wallet_amount'], 2)} XOF",
                                      style: TextStyle(
                                        color: ColorConstant.indigo300,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 25.0,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: height * 0.037,
                                  ),
                                ],
                              ),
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
                                  bottomRight: Radius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: height * 0.02,
                    ),
                    /* Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15.0),
                      child: Row(
                        children: [
                          if (controller.balanceAmount.value['wallet_amount'] >=
                              10000) ...[
                            SizedBox(
                              width: width * 0.04,
                            ),
                            Expanded(
                              child: RoundedLoadingButton(
                                controller: controller.btnController,
                                onPressed: () {
                                  controller.btnController.stop();
                                },
                                child: Text(
                                  "Retirer",
                                  style: TextStyle(
                                    color: ColorConstant.indigo300,
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                color: ColorConstant.whiteA700,
                                borderRadius: 10.0,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ) */
                  ],
                ),
                Expanded(child: Obx(() {
                  if (controller.loading.value) {
                    return Container(
                      height: double.infinity,
                      color: ColorConstant.indigo30019,
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }
                  if (wallet_history_list.isEmpty) {
                    return Container(
                      height: double.infinity,
                      color: ColorConstant.indigo30019,
                      child: RefreshIndicator(
                        onRefresh: controller.getAbsWalletHistory,
                        child: Center(
                          child: Text("lbl_empty_transaction".tr),
                        ),
                      ),
                    );
                  }
                  dynamic histories = controller.absWalletHistoryList.value;
                  return ListView.builder(
                    itemCount: histories.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2.0, vertical: 5.0),
                        child: RefreshIndicator(
                          onRefresh: controller.getAbsWalletHistory,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: size.width * 0.4,
                                      child: Row(
                                        children: [
                                          CustomImageView(
                                            svgPath: counterType(
                                                histories[index]
                                                    ['type'])['icon'],
                                          ),
                                          SizedBox(
                                            width: width * 0.025,
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "${counterType(histories[index]['type'])['libel']}"
                                                    .tr,
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight:
                                                        FontWeight.w700),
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
                                      " ${counterType(histories[index]['type'])['signe']} ${formatNumber(histories[index]["amount"], 2)} XOF",
                                      style: TextStyle(
                                          color: counterType(histories[index]
                                              ['type'])['color'],
                                          fontSize: 16,
                                          fontWeight: FontWeight.w800),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  '${getFormattedDateTime(histories[index]["created_at"])}',
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400),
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
                }))
              ],
            ),
          ),
        );
      }),
    );
  }

  counterType(type) {
    switch (type) {
      case "bonus":
        return {
          "libel": "lbl_bonus",
          "signe": "+",
          "icon": ImageConstant.imgArrowdownTeal500,
          "color": ColorConstant.teal500
        };
        case "Recharge":
        return {
          "libel": "lbl_recharge",
          "signe": "+",
          "icon": ImageConstant.imgArrowdownTeal500,
          "color": ColorConstant.teal500
        };
        case "Bonus 50 courses client":
        return {
          "libel": "lbl_bonus_50_courses_client",
          "signe": "+",
          "icon": ImageConstant.imgArrowdownTeal500,
          "color": ColorConstant.teal500
        };
        case "Bonus 50 courses transporteur":
        return {
          "libel": "lbl_bonus_50_courses_zem",
          "signe": "+",
          "icon": ImageConstant.imgArrowdownTeal500,
          "color": ColorConstant.teal500
        };
        case "Bonus d'affiliation":
        return {
          "libel": "lbl_bonus_affiliation_client",
          "signe": "+",
          "icon": ImageConstant.imgArrowdownTeal500,
          "color": ColorConstant.teal500
        };
        case "Bonus d'affiliation":
        return {
          "libel": "lbl_bonus_affiliation_zem",
          "signe": "+",
          "icon": ImageConstant.imgArrowdownTeal500,
          "color": ColorConstant.teal500
        };
      case "withdrawal":
        return {
          "libel": "lbl_withdrawal",
          "signe": "+",
          "icon": ImageConstant.imgArrowdownTeal500,
          "color": ColorConstant.teal500
        };

      case "debit":
        return {
          "libel": "lbl_debit",
          "signe": "-",
          "icon": ImageConstant.imgArrowupIndigo300,
          "color": ColorConstant.indigo300
        };
    }
    return {
      "libel": "lbl_debit",
      "signe": "-",
      "icon": ImageConstant.imgArrowupIndigo300,
      "color": ColorConstant.red400
    };
  }

  onTapArrowleft14() {
    Get.back();
  }
}
