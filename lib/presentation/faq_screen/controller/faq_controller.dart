import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';

class FaqController extends GetxController {
  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();

  final apiClient = ApiClient();

  RxBool loading = true.obs;

  var allFaqsList = [].obs;

  RxList<bool> expandedStates = <bool>[].obs;

  @override
  void onInit() {
    super.onInit();
    getAllFAQs();
  }

  Future<void> getAllFAQs() async {
    try {
      loading.value = true;
      var response = await apiClient.getFromApi("$allFaqsUrl");
      if (response != null && response["result"] != null) {
        if (response["result"] is List) {
          
          allFaqsList.value = response["result"];

          expandedStates.value = List.generate(allFaqsList.length, (_) => false);

          print("ALL FAQS LIST :::::: ${allFaqsList.value}");
        }
        loading.value = false;
      } else {
        appSnackBar("type", "Erreur", "Erreur lors de la récupération des FAQs");
      }
    } catch (e) {
      appSnackBar("error", "Erreur", e.toString());
      debugPrint("error message :::::::: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }
}
