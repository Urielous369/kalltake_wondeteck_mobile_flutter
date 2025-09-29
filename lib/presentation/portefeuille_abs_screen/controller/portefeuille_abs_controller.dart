import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intram_sdk_flutter/intram_sdk_flutter.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';

class AbsWalletController extends GetxController {
  AbsWalletController();

  final userSessionServiceInjected = Get.find<UserSessionServiceInjected>();

  var absWalletHistoryList = [].obs;

  final RoundedLoadingButtonController btnController =
      RoundedLoadingButtonController();

  final apiClient = ApiClient();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController priceController = TextEditingController();

  ProfilController profileController = Get.put(ProfilController());

  var userId;
  var balanceAmount = {}.obs;
  var walletHistoryDatas = {}.obs;
  RxBool loading = true.obs;

  // Déclarez ces variables comme null ou avec un type explicite
  bool? required_user_information;
  dynamic custom_user_information;

  // Déclarez comme null initialement
  IntramSdkPayment? intramSdkPayment;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    priceController.text = "500";
    getAbsWalletBalance();
    getAbsWalletHistory();
  }

  Future<void> getAbsWalletBalance() async {
    userId = profileController.userProfil.value['_id'];
    try {
      loading.value = true;
      var response = await apiClient.getFromApi('$absWalletBalanceUrl$userId');
      if (response != null && response['result'] != null) {
        if (response['result'].containsKey("errors")) {
          appSnackBar(
              "error", "find_user_failed".tr, response["result"]["errors"][0]);
        } else {
          balanceAmount.value = response['result'];
          print("LA BALANCE DE L'UTILISATEUR EST ${balanceAmount.value}");
        }
      } else {
        appSnackBar("error", "find_user_title".tr, "find_user_failed".tr);
      }
    } catch (e) {
      appSnackBar("error", "find_user_failed".tr, e.toString());
      debugPrint("error message :::::::: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }

  Future<void> getAbsWalletHistory() async {
    userId = profileController.userProfil.value['_id'];
    try {
      loading.value = true;
      var response = await apiClient.getFromApi('$absWalletHistoryUrl$userId');
      if (response != null && response['result'] != null) {
        absWalletHistoryList.value = response['result'];

      }
    } catch (e) {
      debugPrint("error message wallet history :::::::: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }

  Future<void> loadPage() async{
    getAbsWalletBalance();
    getAbsWalletHistory();
  }
}
