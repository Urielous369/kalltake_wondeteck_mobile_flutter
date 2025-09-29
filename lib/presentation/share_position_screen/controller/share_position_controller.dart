import 'package:flutter/cupertino.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/share_position_screen/models/share_position_model.dart';

import '../../../app/getxservice/UserSessionServiceInjected.dart';
import '../../../data/apiClient/api_client.dart';
import '../../../widgets/custom_item_share_position_view.dart';

class SharePositionController extends GetxController {
  Rx<SharePositionModel> sharePositionModelObj = SharePositionModel().obs;

  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();

  final apiClient = ApiClient();

  dynamic share_froms = [].obs;
  dynamic share_tos = [].obs;

  RxBool loading_share_froms = true.obs;
  RxBool loading_share_tos = true.obs;

  final RoundedLoadingButtonController btnController =
  RoundedLoadingButtonController();

  @override
  void onReady() {
    super.onReady();
    loadShareFrom();
    loadShareTo();
  }

  @override
  void onClose() {
    super.onClose();
  }

  loadShareFrom() async {
    share_froms.value = [];
    var response = await apiClient.getFromApi(sharePositionUrl +
        "?share_from=" +
        userSessionServiceInjected.user["identity"]["_id"]+"&\$sort[createdAt]=-1&\$limit=6");

    share_froms.value.add(
        Container(
            child: Text("mine_share_position_empty".tr,
                maxLines: null,
                textAlign: TextAlign.left,
                style: AppStyle
                    .txtMontserratRomanRegular14deepOrange100
                    .copyWith(
                    height:
                    getVerticalSize(2.00))))
    );
    if (response["result"] != null) {
      if (!response["result"].containsKey("errors")) {
        dynamic data = response["result"]["data"];
        if(data.length>0){
          share_froms.value = [];
          for (int i = 0; i < data.length; i++) {
            share_froms.value.add(CustomItemSharePositionView(
              user: data[i]["share_to"],
              latitude: data[i]["latitude"].toString(),
              longitude: data[i]["longitude"].toString(),
              country:  data[i]["indication"].toString(),
            ));
          }
        }

      }
    }
    loading_share_froms.value = false;

  }

  loadShareTo() async {
    share_tos.value = [];
    var response = await apiClient.getFromApi(sharePositionUrl +
        "?share_to=" +
        userSessionServiceInjected.user["identity"]["_id"]+"&\$sort[createdAt]=-1&\$limit=6");
    share_tos.value.add(
        Container(
            child: Text("send_share_position_empty".tr,
                maxLines: null,
                textAlign: TextAlign.left,
                style: AppStyle
                    .txtMontserratRomanRegular14deepOrange100
                    .copyWith(
                    height:
                    getVerticalSize(2.00))))
    );
    if (response["result"] != null) {
      if (!response["result"].containsKey("errors")) {
        dynamic data = response["result"]["data"];
        if(data.length>0){
          share_tos.value = [];
          for (int i = 0; i < data.length; i++) {
            share_tos.value.add(CustomItemSharePositionView(
              user: data[i]["share_from"],
              latitude: data[i]["latitude"].toString(),
              longitude: data[i]["longitude"].toString(),
              country: data[i]["indication"].toString(),
            ));
          }
        }
      }
    }
    loading_share_tos.value = false;

  }


}
