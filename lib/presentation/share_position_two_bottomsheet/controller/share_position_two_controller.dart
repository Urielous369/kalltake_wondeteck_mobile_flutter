import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/share_position_screen/controller/share_position_controller.dart';
import 'package:zpickup_mobile/presentation/share_position_two_bottomsheet/models/share_position_two_model.dart';
import 'package:flutter/material.dart';

import '../../../app/getxservice/UserSessionServiceInjected.dart';
import '../../../data/apiClient/api_client.dart';

class SharePositionTwoController extends GetxController {
  TextEditingController group625Controller = TextEditingController();

  Rx<SharePositionTwoModel> sharePositionTwoModelObj =
      SharePositionTwoModel().obs;

  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();

  SharePositionController controllerSharePositionController = Get.put(SharePositionController());


  RxBool loading = false.obs;

  dynamic accounts = [].obs;

  final apiClient = ApiClient();

  TextEditingController searchController = TextEditingController();
  TextEditingController indicatonController = TextEditingController();

  Rx<LatLng> latlng = LatLng(6.3597215599156875, 2.395577391749427).obs;

  RxString share_to_identity_id = "".obs;

  RxString step = "choose_identity".obs; //choose_identity, set_indication, shared

  final RoundedLoadingButtonController btnController =
  RoundedLoadingButtonController();

  @override
  void onReady() {
    super.onReady();
    latlng.value = currentPosition();
  }

  @override
  void onClose() {
    super.onClose();
    group625Controller.dispose();
  }

  searchUserIdentity(String text) async {
    loading.value = true;
    String identity_id = userSessionServiceInjected.user["identity"]["_id"];
    accounts.value = [];
    var response =
        await apiClient.getFromApi(identityUrl + "?firstname[\$search]=" + text+"&_id[\$ne]="+identity_id);
    if (response["result"] != null) {
      if (!response["result"].containsKey("errors")) {
        dynamic data = response["result"]["data"];
        if(data.length>0){
          for (int i = 0; i < data.length; i++) {
            accounts.value.add(
                InkWell(
                  child: Padding(
                    padding: getPadding(
                      top: 17,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: getSize(
                            20.00,
                          ),
                          width: getSize(
                            20.00,
                          ),
                          decoration: AppDecoration
                              .fillIndigo300
                              .copyWith(
                              borderRadius:
                              BorderRadiusStyle
                                  .roundedBorder36),
                          child: CustomImageView(
                            imagePath: ImageConstant.imgProfil3,
                            height: getSize(
                              20.00,
                            ),
                            width: getSize(
                              20.00,
                            ),
                            radius: BorderRadius.circular(
                              getHorizontalSize(
                                10.00,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: getPadding(
                            left: 9,
                            top: 1,
                          ),
                          child: Text(
                            data[i]["firstname"]+" "+data[i]["lastname"],
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.left,
                            style: AppStyle.txtPoppinsRegular12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  onTap: (){
                    share_to_identity_id.value = data[i]["_id"];
                    step.value = "set_indication";
                    },
                )
            );
          }
        }
      }
    }
    loading.value = false;
  }


  shareMyPosition() async{
    String identity_id = userSessionServiceInjected.user["identity"]["_id"];

    Map<String, dynamic> map = {
      "share_to":share_to_identity_id.value,
      "share_from":identity_id,
      "indication":indicatonController.text,
      "longitude":latlng.value.longitude,
      "latitude":latlng.value.latitude
    };
    var response = await apiClient.postFromApi(sharePositionUrl, map);

    if (response["result"] != null) {
      if (!response["result"].containsKey("errors")) {
        appSnackBar("success", "lbl_mes_positions".tr, "msg_position_partager_success".tr);
        step.value = "shared";
        controllerSharePositionController.loadShareFrom();
      }
    } else {
      appSnackBar("error", "lbl_mes_positions".tr, response["error"]);
    }
   btnController.stop();

  }


}
