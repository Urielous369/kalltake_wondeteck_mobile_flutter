import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';

class ShareController extends GetxController {
  ShareController();

  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();

  final apiClient = ApiClient();

  var userId;
  var referralDetails = {}.obs;

  var referralsList = [].obs;
  final isLoading = false.obs;

  RxBool loading = true.obs;

  Rx<String> step_1 = "".obs;
  Rx<String> step_2 = "".obs;
  Rx<String> step_3 = "".obs;
  Rx<String> step_4 = "".obs;

  Rx<String> description_1 = "".obs;
  Rx<String> description_2 = "".obs;

  @override
  void onInit() {
    super.onInit();
    getShareDetails();
    getReferralsList();

    loadData();

    getReferralConfigsStep1();
    getReferralConfigsStep2();
    getReferralConfigsStep3();
    getReferralConfigsStep4();
    getReferralConfigsDescription1();
    getReferralConfigsDescription2();
  }

  Future<void> loadData() async {
    try {
      isLoading.value = true;
      // Simuler un délai de chargement (à remplacer par vos vrais appels API)
      await Future.delayed(Duration(seconds: 2));

      // Mettez ici vos appels pour charger les données
      await getShareDetails();
      // autres chargements de données...
    } catch (e) {
      print('Erreur lors du chargement: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getShareDetails() async {
    userId = userSessionServiceInjected.user['_id'];
    try {
      loading.value = true;
      var response = await apiClient.getFromApi('$shareStatsUrl$userId');

      if (response != null && response["result"] != null) {
        if (response["result"].containsKey("errors")) {
          appSnackBar(
              "error", "find_user_failed".tr, response["result"]["errors"][0]);
        } else {
          loading.value = false;
          referralDetails.value = response["result"];
          print("REFERRAL DETAILS :::::: ${referralDetails.value}");
        }
      } else {
        appSnackBar("error", "find_user_failed".tr, "find_user_failed".tr);
      }
    } catch (e) {
      appSnackBar("error", "load_stats_failed".tr, e.toString());
      debugPrint("error message :::::::: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }

  Future<void> getReferralsList() async {
    userId = userSessionServiceInjected.user['_id'];
    try {
      loading.value = true;
      var response = await apiClient.getFromApi('$referralsListUrl$userId');

      if (response != null && response["result"] != null) {
        // Vérifier si result est une liste
        if (response["result"] is List) {
          referralsList.value = response["result"];
          print("REFERRALS LIST :::::: ${referralsList.value}");
        }
        loading.value = false;
      } else {
        appSnackBar(
            "error", "find_referrals_failed".tr, "find_referrals_failed".tr);
      }
    } catch (e) {
      appSnackBar("error", "load_referrals_failed".tr, e.toString());
      debugPrint("error message :::::::: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }

  getReferralConfigsStep1() async {
    var response =
        await apiClient.getFromApi(configsUrl + "by-key/referal-1-title");
    if (response["result"] != null) {
      step_1.value = response["result"]["value"];
    }
  }

  getReferralConfigsStep2() async {
    var response =
        await apiClient.getFromApi(configsUrl + "by-key/referal-2-title");
    if (response["result"] != null) {
      step_2.value = response["result"]["value"];
    }
  }

  getReferralConfigsStep3() async {
    var response =
        await apiClient.getFromApi(configsUrl + "by-key/referal-3-title");
    if (response["result"] != null) {
      step_3.value = response["result"]["value"];
    }
  }

  getReferralConfigsStep4() async {
    var response =
        await apiClient.getFromApi(configsUrl + "by-key/referal-4-title");
    if (response["result"] != null) {
      step_4.value = response["result"]["value"];
    }
  }

  getReferralConfigsDescription1() async {
    var response =
        await apiClient.getFromApi(configsUrl + "by-key/referal-1-description");
    if (response["result"] != null) {
      description_1.value = response["result"]["value"];
    }
  }

  getReferralConfigsDescription2() async {
    var response =
        await apiClient.getFromApi(configsUrl + "by-key/referal-2-description");
    if (response["result"] != null) {
      description_2.value = response["result"]["value"];
    }
  }
}
