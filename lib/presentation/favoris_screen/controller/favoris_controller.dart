import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/favoris_screen/models/favoris_model.dart';

import '../../../app/getxservice/UserSessionServiceInjected.dart';
import '../../../data/apiClient/api_client.dart';

class FavorisController extends GetxController {
  Rx<FavorisModel> favorisModelObj = FavorisModel().obs;
  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();
  final apiClient = ApiClient();

  dynamic products = [].obs;

  RxBool loading = true.obs;

  @override
  void onReady() {
    super.onReady();
    getAllProductOnBasketByIds();
  }

  @override
  void onClose() {
    super.onClose();
  }

  getAllProductOnBasketByIds() async {
    Map<String, dynamic> parameters = {
    };
    List<String> idsList = userSessionServiceInjected.favoris;
    for(int i=0; i<idsList.length; i++){
      if(idsList[i]==""){
        idsList.removeAt(i);
      }
    }
    if(idsList.length>0){
      for(int i=0; i<idsList.length; i++){
        if(idsList[i]!=""){
          parameters[productsIds] =  idsList[i];
        }
      }
      var response =
      await apiClient.getFromApi(getRecentProductUrl, parameters: parameters);
      if (response["result"] != null) {
        if (!response["result"].containsKey("errors")) {
          products.value = response["result"]["data"];
        }
      }
    }
    loading.value = false;
  }
}
