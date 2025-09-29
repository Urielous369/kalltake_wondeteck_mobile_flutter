import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/image_constant.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/presentation/portefeuille_screen/controller/portefeuille_controller.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';

class DemandRetraitScreen extends GetWidget<WalletController> {
  String getFormattedDate(String createdAt) {
    // Initialize French localization data
    initializeDateFormatting('fr_FR');

    DateTime dateTime = DateTime.parse(createdAt).toLocal();
    return DateFormat('EEE. dd MMM yyyy', 'fr_FR').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    var withDrawDemandInfo = controller.walletWithdrawInfosList;
    return Scaffold(
      appBar: AppBar(
        title: AppbarTitle(text: 'Demande de retraits'),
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

        if (withDrawDemandInfo.isEmpty) {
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

        dynamic demandHistory = controller.walletWithdrawInfosList.value;

        return Container(
          color: ColorConstant.indigo30019,
          child: RefreshIndicator(
            onRefresh: controller.getWithdrawWalletInfosHistory,
            child: ListView.builder(
              itemCount: demandHistory.length,
              itemBuilder: (BuildContext context, int index) {
                var demandItem = demandHistory[index];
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
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Montant: ${demandItem['amount']} XOF',
                                          style: TextStyle(fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: 1,
                              ),
                              Container(
                                width: 80,
                                decoration: BoxDecoration(
                                    color: demandItem['status'] == 'pending'
                                        ? ColorConstant.orange600.withOpacity(0.2)
                                        : demandItem['status'] == 'validated'
                                        ? ColorConstant.green.withOpacity(0.2)
                                        : demandItem['status'] == 'rejected'
                                        ? ColorConstant.red400.withOpacity(0.2)
                                        : ColorConstant.indigo300.withOpacity(0.2),
                                    borderRadius: BorderRadius.all(Radius.circular(8))),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 5.0, vertical: 3.0),
                                  child: Text(
                                    demandItem['status'] == 'pending'
                                        ? 'En cours'
                                        : demandItem['status'] == 'validated'
                                        ? 'Validée'
                                        : demandItem['status'] == 'rejected'
                                        ? 'Rejetée'
                                        : 'Acceptée',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12,
                                      color: demandItem['status'] == 'pending'
                                          ? ColorConstant.orange600
                                          : demandItem['status'] == 'validated'
                                          ? ColorConstant.green
                                          : demandItem['status'] == 'rejected'
                                          ? ColorConstant.red400
                                          : ColorConstant.indigo300,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Text('Date: ${getFormattedDate(demandItem['created_at'])}'),
                          Divider(
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  ),
                );

                  /*Card(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(
                      'Montant: ${demandItem['amount']} XOF',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle:
                        Text('Date: ${getFormattedDate(demandItem['created_at'])}'),
                    trailing: Container(
                      width: 80,
                      decoration: BoxDecoration(
                          color: demandItem['status'] == 'pending'
                              ? ColorConstant.orange600.withOpacity(0.2)
                              : demandItem['status'] == 'validated'
                                  ? ColorConstant.green.withOpacity(0.2)
                                  : demandItem['status'] == 'rejected'
                                      ? ColorConstant.red400.withOpacity(0.2)
                                      : ColorConstant.indigo300.withOpacity(0.2),
                          borderRadius: BorderRadius.all(Radius.circular(8))),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 5.0, vertical: 3.0),
                        child: Text(
                          demandItem['status'] == 'pending'
                              ? 'En cours de traitement'
                              : demandItem['status'] == 'validated'
                                  ? 'Validée'
                                  : demandItem['status'] == 'rejected'
                                      ? 'Rejetée'
                                      : 'Acceptée',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 12,
                            color: demandItem['status'] == 'pending'
                                ? ColorConstant.orange600
                                : demandItem['status'] == 'validated'
                                    ? ColorConstant.green
                                    : demandItem['status'] == 'rejected'
                                        ? ColorConstant.red400
                                        : ColorConstant.indigo300,
                          ),
                        ),
                      ),
                    ),
                  ),
                );*/
              },
            ),
          ),
        );
      }),
    );
  }

  onTapArrowleft14() {
    Get.back();
  }
}
