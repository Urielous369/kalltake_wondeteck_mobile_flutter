import 'dart:convert';
import 'package:zpickup_mobile/core/app_export.dart';

import '../../data/apiClient/api_client.dart';
import '../../data/functions/Functions.dart';


class UserSessionServiceInjected extends GetxService {
  dynamic user = {}.obs;
  RxMap<dynamic,dynamic> profil = {}.obs;
  RxString language = "fr".obs;
  RxBool user_exist = false.obs;
  RxBool user_token_exist = false.obs;
  RxString user_token = "".obs;
  RxString type_account = "".obs;
  RxString choose_without_login_type_account = "".obs;
  dynamic favoris = [].obs;
  dynamic productsOnBasket = {}.obs;
  RxString profileValidationStatus = ''.obs;

  Future<UserSessionServiceInjected> init() async {
    await updateUser();
    return this;
  }

  updateUser() async{
    dynamic data = await getSharedPrefReturn(prefUser);
    user = jsonDecode(data);
  }

  Future<void> fetchProfileValidationStatus() async {
    try {
      String fetchProfileStatus = await getProfileValidationStatus();
      profileValidationStatus.value = fetchProfileStatus;
    } catch(e) {
      print("Erreur lors de la récupération du statut utilisateur : $e");
      profileValidationStatus.value = "unknown";
    }
  }

  Future<String> getProfileValidationStatus() async {
    final apiClient = ApiClient();
    final response = await apiClient.getFromApi(getConnectedUserUrl);

    if (response != null && response["result"] != null) {
      final data = response["result"];
      return data['zem']['profile_validation_status'];
    } else {
      throw Exception("Échec de la récupération du statut utilisateur");
    }
  }
}