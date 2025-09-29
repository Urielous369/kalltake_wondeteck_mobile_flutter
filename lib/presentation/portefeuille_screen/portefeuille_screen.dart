import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/image_constant.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/portefeuille_screen/controller/portefeuille_controller.dart';
import 'package:zpickup_mobile/theme/app_style.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';
import 'package:zpickup_mobile/widgets/custom_drop_down_country.dart';
import 'package:zpickup_mobile/widgets/custom_image_view.dart';
import 'package:zpickup_mobile/widgets/custom_text_form_field.dart';
import 'package:zpickup_mobile/presentation/portefeuille_screen/pages/demand_retrait_screen.dart';

class WalletScreen extends GetWidget<WalletController> {
  // Fonction pour formater la date
  String getFormattedDate(String createdAt) {
    // Initialize French localization data
    initializeDateFormatting('fr_FR');

    DateTime dateTime = DateTime.parse(createdAt).toLocal();
    return DateFormat('EEE. dd MMM yyyy', 'fr_FR').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    var wallet_history_list = controller.walletHistoryList;

    controller.refreshMinWithdrawAmount();
    
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        title: AppbarTitle(text: 'lbl_text_mon_portefeuille'.tr),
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
      floatingActionButton: Obx(() {
        if (controller.walletWithdrawInfosList.isNotEmpty) {
          return FloatingActionButton(
            onPressed: () {
              Get.to(() => DemandRetraitScreen());
            },
            backgroundColor: ColorConstant.indigo300,
            child: Icon(
              Icons.history,
              color: Colors.white,
            ),
            tooltip: 'Historique des demandes de retrait',
          );
        }
        return SizedBox.shrink();
      }),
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
            onRefresh: () async {
              await controller.loadPage();
              await controller.refreshMinWithdrawAmount();
            },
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
                            height: height * 0.20,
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
                                        Radius.circular(
                                            10.0) //                 <--- border radius here
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.add,
                                    color: Colors.black,
                                  ),
                                ),
                                onTap: () {
                                  bottomSheetInputKm(context);
                                },
                              )),
                          if (controller.balanceAmount.value['wallet_amount'] >=
                              controller.minWithdrawWalletAmount.value) ...[
                            Positioned(
                                left: 5,
                                child: InkWell(
                                  child: Container(
                                    margin: const EdgeInsets.all(15.0),
                                    padding: const EdgeInsets.all(3.0),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          color: ColorConstant.indigo300),
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(
                                              10.0) //                 <--- border radius here
                                      ),
                                    ),
                                    child: Icon(
                                      Icons.remove,
                                      color: Colors.black,
                                    ),
                                  ),
                                  onTap: () {
                                    bottomSheetWithdrawWallet(context);
                                  },
                                )),
                          ],
                        ],
                      ),
                    ),
                    SizedBox(
                      height: height * 0.02,
                    ),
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
                        onRefresh: controller.getWalletHistory,
                        child: Center(
                          child: Text("lbl_empty_transaction".tr),
                        ),
                      ),
                    );
                  }
                  dynamic histories = controller.walletHistoryList.value;
                  return ListView.builder(
                    itemCount: histories.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2.0, vertical: 5.0),
                        child: RefreshIndicator(
                          onRefresh: controller.getWalletHistory,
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
      case "withdrawal":
        return {
          "libel": "lbl_debit",
          "signe": "-",
          "icon": ImageConstant.imgArrowupIndigo300,
          "color": ColorConstant.indigo300
        };

      case "recharge":
        return {
          "libel": "lbl_recharge",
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

  bottomSheetInputKm(context) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) => Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            height: size.height * 0.3,
            child: Padding(
              padding:
              EdgeInsets.only(top: 20, right: 20, left: 20, bottom: 10),
              child: Form(
                  key: controller.formKey,
                  child: Column(
                    children: [
                      Text("lbl_recharge_wallet_title".tr,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.left,
                          style: AppStyle.txtPoppinsBold14Red400.copyWith(
                              height: getVerticalSize(1.00), fontSize: 18)),
                      SizedBox(
                        height: 15,
                      ),
                      Padding(
                        padding: getPadding(
                          top: 15,
                        ),
                        child: CustomTextFormField(
                          width: 295,
                          controller: controller.priceController,
                          textInputType: TextInputType.number,
                          hintText: "lbl_price_recharge".tr,
                          margin: getMargin(
                            left: 13,
                            top: 4,
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              controller.btnController.stop();
                              return 'lbl_price_recharge_required'.tr;
                            } else {
                              if (int.parse(value) < 500) {
                                controller.btnController.stop();
                                return 'msg_price_recharge_required'.tr;
                              }
                            }
                            return null;
                          },
                        ),
                      ),
                      Padding(
                        padding: getPadding(left: 30, right: 29, top: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoundedLoadingButton(
                              width: size.width * 0.6,
                              height: getSize(50),
                              child: Text("lbl_recharger".tr,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Poppins")),
                              controller: controller.btnController,
                              onPressed: () {
                                if (controller.formKey.currentState!
                                    .validate()) {
                                  controller.initiatePayment(
                                      context,
                                      getValue(
                                          controller.priceController.text));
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

  bottomSheetWithdrawWallet(context) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) => Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            height: size.height * 0.4,
            child: Padding(
              padding:
              EdgeInsets.only(top: 20, right: 20, left: 20, bottom: 10),
              child: Form(
                  key: controller.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Faire une demande de retrait",
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.left,
                          style: AppStyle.txtPoppinsBold14Red400.copyWith(
                              height: getVerticalSize(1.00), fontSize: 18)),
                      SizedBox(height: 15),
                      Text("Montant minimum: ${controller.minWithdrawWalletAmount.value} XOF",
                          style: TextStyle(
                              color: ColorConstant.indigo300,
                              fontSize: 14)),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Container(
                            child: Obx(
                                  () => CustomDropDownCountry(
                                width: 90,
                                focusNode: FocusNode(),
                                hintText: "lbl_229".tr,
                                margin: getMargin(
                                  left: 6,
                                  top: 0,
                                  bottom: 0,
                                ),
                                decorationCustom: InputDecoration(
                                  border: InputBorder.none,
                                ),
                                items: controller.countries.value,
                                selected_item:
                                controller.dropDownValueCountry.value,
                                onChanged: (value) {
                                  controller.onSelected(value);
                                },
                              ),
                            ),
                          ),
                          CustomTextFormField(
                            width: 200,
                            focusNode: FocusNode(),
                            controller: controller.phoneNumberController,
                            hintText: "msg_num_ro_de_t_l_phone".tr,
                            fontStyle: null,
                            textInputType: TextInputType.number,
                            variant: TextFormFieldVariant.None,
                            validator: (value) {
                              if (value!.isEmpty) {
                                controller.btnController.stop();
                                return 'msg_rensigner_num'.tr;
                              }
                              if (value.length != 10) {
                                controller.btnController.stop();
                                return 'msg_num_ro_de_t_l_phone_required'.tr;
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                      Padding(
                        padding: getPadding(top: 15),
                        child: CustomTextFormField(
                          width: 295,
                          controller: controller.priceController,
                          textInputType: TextInputType.number,
                          hintText: "Montant à retirer",
                          margin: getMargin(left: 13, top: 4),
                          validator: (value) {
                            if (value!.isEmpty) {
                              controller.btnController.stop();
                              return 'lbl_price_recharge_required'.tr;
                            }
                            if (int.parse(value) < 500) {
                              controller.btnController.stop();
                              return 'Le montant minimum de retrait est de 500 XOF';
                            }
                            if (getDoubleValue(value) > getDoubleValue(controller
                                .balanceAmount.value['wallet_amount']
                                .toString())) {
                              controller.btnController.stop();
                              return 'Solde insuffisant';
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: 20),
                      Padding(
                        padding: getPadding(left: 30, right: 29, top: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoundedLoadingButton(
                              width: size.width * 0.6,
                              height: getSize(50),
                              child: Text("Faire la demande",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Poppins")),
                              controller: controller.btnController,
                              onPressed: () {
                                if (controller.formKey.currentState!
                                    .validate()) {
                                  controller.withdrawWallet();
                                }
                                controller.btnController;
                                Get.back();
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
