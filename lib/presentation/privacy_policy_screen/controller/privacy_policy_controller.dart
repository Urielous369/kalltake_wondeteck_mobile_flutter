import 'package:get/get.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';

class PrivacyPolicyController extends GetxController {
  final apiClient = ApiClient();
  final privacyPolicy = RxMap<String, dynamic>();
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    getPrivacyPolicy();
  }

  Future<void> getPrivacyPolicy() async {
    isLoading.value = true;
    var response = await apiClient.getFromApi(privacyPolicyUrl);

    if (response.containsKey("result") && response["result"] is List) {
      final resultList = response["result"] as List;
      if (resultList.isNotEmpty) {
        // Prendre le dernier élément de la liste
        privacyPolicy.value = Map<String, dynamic>.from(resultList.last);
      } else {
        // Gérer le cas où la liste est vide
        privacyPolicy.value = {};
      }
      print("cgu response: ${privacyPolicy.value}");
    }

    isLoading.value = false;
  }
}