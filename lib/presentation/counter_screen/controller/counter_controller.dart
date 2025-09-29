import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intram_sdk_flutter/intram_sdk_flutter.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/counter_screen/model/counter_model.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';

class CounterController extends GetxController {
  CounterController();

  var counterHistoryList = <CounterModel>[].obs;
  var raceHistoryList = <RaceModel>[].obs;
  Rx<double> buy_km = 0.0.obs;
  Rx<double>  km_price = 1.0.obs;
  final userSessionServiceInjected = Get.find<UserSessionServiceInjected>();

  TextEditingController priceController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();


  final RoundedLoadingButtonController btnController =
  RoundedLoadingButtonController();

  final apiClient = ApiClient();

  ProfilController profileController = Get.put(ProfilController());

  var userZemId;
  var counterInfos = {}.obs;
  var counterDatas = {}.obs;
  var racesHistoryDatas = {}.obs;
  RxBool loading = true.obs;

  IntramSdkPayment? intramSdkPayment;


  @override
  void onInit() {
    super.onInit();
    priceController.text = "12";
    userZemId = profileController.userProfil.value['zem']?['_id'];
    bool required_user_information = false;
    dynamic custom_user_information = {
      "message":"Bienvenue sur KallTake, veuillez éffectuer votre paiement pour recharger votre portefeuille",
      "firstname": userSessionServiceInjected.user['firstname'],
      "lastname":  userSessionServiceInjected.user['lastname'],
      "email": userSessionServiceInjected.user['email']
    };
    intramSdkPayment = IntramSdkPayment(public_key, private_key, secret_key,
        merchant_key, required_user_information, custom_user_information);
    if (userZemId != null) {
      getConfig();
      getZemCounterInfo();
      getCounterHistory();
    }
  }

  Future<void> getZemCounterInfo() async {


    if (userZemId == null) {
      userZemId = profileController.userProfil.value['zem']?['_id'];
    }

    if (userZemId == null) {
      appSnackBar("error", "Erreur", "ID utilisateur non disponible");
      loading.value = false;
      return;
    }


    try {
      loading.value = true;
      var response =
      await apiClient.getFromApi('$getZemCounterInfosUrl$userZemId');
      if (response != null && response['result'] != null) {
        if (response["result"].containsKey("errors")) {
          appSnackBar(
              "error", "find_user_failed".tr, response["result"]["errors"][0]);
        } else {
          print("ID DU ZEM ::: $userZemId");
          counterInfos.value = response['result'];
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

  Future<void> getCounterHistory() async {
    userZemId = profileController.userProfil.value['zem']['_id'];
    try {
      loading.value = true;
      var response = await apiClient.getFromApi('$getCounterHistoryUrl$userZemId');
      if (response != null && response['result'] != null) {
        if (response['result'].containsKey('errors')) {
          appSnackBar("error", "find_user_failed".tr, response["result"]["errors"][0]);
        } else {
          counterDatas.value = response['result'];
          print("HISTORIQUE DU COMPTEUR: ${counterDatas.value}");
        }
      } else {
        print("Erreur : réponse inattendue de l'API -> $response");
      }
    } catch (e) {
      debugPrint("error message history :::::::: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }

  Future<dynamic> initiatePayment(BuildContext context, int amount) async {
    bool sandbox = pay_sandbox;
    String store_name = "KallTake";
    String color = "#282C7D";
    String logo = "https://www.zpickupgroup.com/wp-content/uploads/2025/07/1748870154906_kalltake.png";

    try {
      if (intramSdkPayment == null) {
        appSnackBar('error', "Erreur", "Echec lors de l'initilaisation du paiement");
        return null;
      }

      dynamic init_payment_result = await intramSdkPayment!
          .makePayment(context, amount, sandbox, store_name, color, logo);

      if (init_payment_result != null) {
        print('Résultat du paiement : $init_payment_result');
        if(init_payment_result['success']){
          rechargeCounter();
        }else{
          appSnackBar('error', "Erreur", "Paiement échoué");
        }
      }else{
        appSnackBar('error', "Erreur", "Paiement échoué");
      }
      btnController.stop();
      return init_payment_result;
    } catch (e) {
      btnController.stop();
      print("Echec lors de l'initilaisation du paiement: ${e.toString()}");
      return null;
    }
  }



  rechargeCounter() async {
    Map<String, dynamic> map = {
      "price_per_km": getDoubleValue(priceController.text),
      "user":userSessionServiceInjected.user["_id"],
      "payment_method":"mobile_money"
    };
    var response = await apiClient.postFromApi(paymentRechargeUrl+userSessionServiceInjected.user["zem"]["_id"], map);
    if(response["result"]!=null){
      priceController.text = "12";
      findKmForPrice();
      await getZemCounterInfo();
      await getCounterHistory();
      btnController.stop();
      Get.back();
    }else{
      appSnackBar("error", "lbl_recharge".tr, response["error"]);
      btnController.stop();
      Get.back();
    }

  }

  rechargeCounterByWallet() async {
    Map<String, dynamic> map = {
      "price_per_km": getDoubleValue(priceController.text),
      "user": userSessionServiceInjected.user["_id"],
      "payment_method": "kalltake_wallet"
    };
    var response = await apiClient.postFromApi(
      buyKilometersByCounterUrl + userSessionServiceInjected.user["zem"]["_id"],
      map,
    );
    if (response["result"] != null) {
      priceController.text = "12";
      findKmForPrice();
      // Rafraîchir les infos AVANT de fermer le bottom sheet
      await getZemCounterInfo();
      await getCounterHistory();
      btnController.stop();
      Get.back(); // Fermer le bottom sheet APRÈS le rafraîchissement
    } else {
      appSnackBar("error", "lbl_recharge".tr, response["error"]);
      btnController.stop();
      Get.back();
    }
  }

  getConfig() async{
    var response = await apiClient.getFromApi(configsUrl+"by-key/km-price");
    if(response["result"]!=null){
      km_price.value = getDoubleValue(response["result"]["value"]);
      findKmForPrice();
    }
  }

  findKmForPrice(){
    buy_km.value = (getDoubleValue(priceController.text)/km_price.value);
  }
}
