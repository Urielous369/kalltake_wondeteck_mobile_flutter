import 'package:get/get.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';

class TermsConditionsController extends GetxController {
  final apiClient = ApiClient();
  final termsConditions = RxMap<String, dynamic>();
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    getTermsConditions();
  }

  Future<void> getTermsConditions() async {
    isLoading.value = true;
    var response = await apiClient.getFromApi(termsConditionsUrl);

    if (response.containsKey("result") && response["result"] is List) {
      final resultList = response["result"] as List;
      if (resultList.isNotEmpty) {
        // Prendre le dernier élément de la liste (ou le premier si vous préférez avec .first)
        termsConditions.value = Map<String, dynamic>.from(resultList.last);
      } else {
        // Gérer le cas où la liste est vide
        termsConditions.value = {};
      }
      print("cgu response: ${termsConditions.value}");
    }

    isLoading.value = false;
  }
}