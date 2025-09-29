import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intram_sdk_flutter/intram_sdk_flutter.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/core/utils/image_constant.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/data/models/country.dart';
import 'package:zpickup_mobile/presentation/portefeuille_screen/model/portefeuille_model.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';

class WalletController extends GetxController {
  WalletController();
  final userSessionServiceInjected = Get.find<UserSessionServiceInjected>();


  var walletHistoryList = [].obs;
  var walletWithdrawInfosList = [].obs;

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

  var minWithdrawWalletAmount = 0.obs;

  // Déclarez ces variables comme null ou avec un type explicite
  bool? required_user_information;
  dynamic custom_user_information;

  // Déclarez comme null initialement
  IntramSdkPayment? intramSdkPayment;

  final countries = <Country>[].obs;
  final dropDownValueCountry = Country(id: "1", name: "name", image: "").obs;
  RxBool loadingCountry = true.obs;

  TextEditingController phoneNumberController = TextEditingController();

  RxString type_account = "".obs;

  @override
  void onReady() {
    super.onReady();
    fetchCountry();
  }

  @override
  void onClose() {
    super.onClose();
  }

  onSelected(dynamic value) {
    dropDownValueCountry.value = value;
  }

  void doSomething() async {
    btnController.stop();
  }

  @override
  void onInit() {
    super.onInit();
    priceController.text = "500";

    getWalletBalance();
    getWalletHistory();
    getWithdrawWalletInfosHistory();
    getMinWithdrawWalletAmount();
    bool required_user_information = false;
    dynamic custom_user_information = {
      "message":"Bienvenue sur KallTake, veuillez éffectuer votre paiement pour recharger votre portefeuille",
      "firstname": userSessionServiceInjected.user['firstname'],
      "lastname":  userSessionServiceInjected.user['lastname'],
      "email": userSessionServiceInjected.user['email']
    };
    intramSdkPayment = IntramSdkPayment(public_key, private_key, secret_key,
        merchant_key, required_user_information, custom_user_information);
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
          rechargeWallet();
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



  Future<void> getWalletBalance() async {
    userId = profileController.userProfil.value['_id'];
    try {
      loading.value = true;
      var response = await apiClient.getFromApi('$getWalletBalanceUrl$userId');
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

  Future<void> getWalletHistory() async {
    userId = profileController.userProfil.value['_id'];
    try {
      loading.value = true;
      var response = await apiClient.getFromApi('$getWalletHistoryUrl$userId');
      if (response != null && response['result'] != null) {
        walletHistoryList.value = response['result'];

      }
    } catch (e) {
      debugPrint("error message wallet history :::::::: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }

  Future<void> getWithdrawWalletInfosHistory() async {
    userId = profileController.userProfil.value['_id'];
    try {
      loading.value = true;
      var response = await apiClient.getFromApi('$getWalletWithdrawInfoUrl$userId');
      if (response != null && response['result'] != null) {
        walletWithdrawInfosList.value = response['result'];
        debugPrint("INFOS SUR LES DEMANDES DE RETRAIT: ${walletWithdrawInfosList.value}");
    }
    } catch (e) {
      debugPrint("ERREUR LORS DE LA RECUPERATION DES DEMANDES: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }


  rechargeWallet() async{
    Map<String, dynamic> map = {
      "user":userSessionServiceInjected.user["_id"],
      "amount":priceController.text
    };
    var response = await apiClient.patchFromApi(walletLinkUrl, map);
    if(response["result"]!=null){
      priceController.text = "500";
      getWalletBalance();
      getWalletHistory();
    }else{
      appSnackBar("error", "lbl_recharge".tr, response["error"]);
    }
    btnController.stop();
    Get.back();
  }

  withdrawWallet() async {
    try {
      print("Début de la méthode withdrawWallet");
      
      // Vérification du solde minimum
      if (int.parse(priceController.text) < 500) {
        print("Montant trop faible");
        appSnackBar("error", 'msg_title'.tr, 'lbl_min_montant_retrait'.tr);
        btnController.stop();
        return;
      }

      // Vérification du solde disponible
      if (int.parse(priceController.text) > int.parse(balanceAmount.value['wallet_amount'].toString())) {
        print("Solde insuffisant");
        appSnackBar("error", "msg_title".tr, 'msg_status_solde'.tr);
        btnController.stop();
        return;
      }

      Map<String, dynamic> map = {
        "amount": int.parse(priceController.text),
        "phone_number": phoneNumberController.text,
        "status": "PENDING"
      };

      print("Données à envoyer: $map");
      print("URL complète: $withdrawWalletUrl${userSessionServiceInjected.user["_id"]}");

      // Vérification de l'URL
      if (withdrawWalletUrl.isEmpty) {
        print("Erreur: withdrawWalletUrl est vide");
        appSnackBar("error", 'msg_title'.tr, 'msg_config_correct'.tr);
        btnController.stop();
        return;
      }

      // Vérification de l'ID utilisateur
      if (userSessionServiceInjected.user["_id"] == null) {
        print("Erreur: ID utilisateur non trouvé");
        appSnackBar("error", 'msg_title'.tr, 'msg_user_session'.tr);
        btnController.stop();
        return;
      }

      print("Tentative d'appel API...");
      var response = await apiClient.postFromApi('$withdrawWalletUrl${userSessionServiceInjected.user["_id"]}', map);
      print("Réponse reçue: $response");

      if (response == null) {
        print("Erreur: Réponse nulle");
        appSnackBar("error", 'msg_title'.tr, 'msg_serveur_nulle'.tr);
        btnController.stop();
        return;
      }

      if (response["result"] != null) {
        print("Retrait réussi");
        appSnackBar("success", 'lbl_succ_ss'.tr, 'msg_demande_retrait_succes'.tr);
        getWalletBalance();
        getWalletHistory();
      } else {
        print("Erreur dans la réponse: ${response["error"]}");
        appSnackBar("error", 'msg_title'.tr, response["error"] ?? 'lbl_error_occured'.tr);
      }
    } catch (e, stackTrace) {
      print("Erreur détaillée: ${e.toString()}");
      print("Stack trace: $stackTrace");
      appSnackBar("error", 'msg_title'.tr, 'msg_demande_retrait_error'.tr);
    } finally {
      btnController.stop();
      Get.back();
    }
  }

  Future<void> getMinWithdrawWalletAmount() async {
    var response = await apiClient.getFromApi(configsUrl + "by-key/balance-minimum");
    if (response["result"] != null) {
      minWithdrawWalletAmount.value = int.parse(response["result"]["value"]);

      priceController.text = minWithdrawWalletAmount.value.toString();
    }
  }

  Future<void> loadPage() async{
    getWalletBalance();
    getWalletHistory();
    getMinWithdrawWalletAmount();
  }

  fetchCountry() {
    loadingCountry.value = true;
    dynamic jsonCountries = [
      {
        "id": "1",
        "image": ImageConstant.imgImage1,
        "name": "+229",
        "selected": true
      },
      /* {
        "id": "2",
        "image": ImageConstant.imgFlagFr,
        "name": "+33",
        "selected": false
      },
      {
        "id": "3",
        "image": ImageConstant.imgFlagUsa,
        "name": "+1",
        "selected": false
      }, */
    ];
    countries.value =
        (jsonCountries as List).map((i) => Country.fromJson(i)).toList();
    if (countries.value.length > 0) {
      dropDownValueCountry.value = countries.value[0];
      onSelected(dropDownValueCountry.value);
    }
    loadingCountry.value = false;
  }

  Future<void> refreshMinWithdrawAmount() async {
    await getMinWithdrawWalletAmount();
  }

}
