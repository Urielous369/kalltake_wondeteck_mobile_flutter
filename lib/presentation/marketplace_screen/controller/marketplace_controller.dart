import 'dart:async';

import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/marketplace_screen/models/marketplace_model.dart';
import 'package:flutter/material.dart';

import '../../../app/getxservice/UserSessionServiceInjected.dart';
import '../../../data/apiClient/api_client.dart';

class MarketplaceController extends GetxController {
  TextEditingController groupThirtySixController = TextEditingController();

  Rx<MarketplaceModel> marketplaceModelObj = MarketplaceModel().obs;
  MarketplaceController();
  RxList products = RxList();
  RxList categories = RxList();
  RxString presentCategoryId = "".obs;
  String lastCategoryId = "--";
  int presentSkip = 0;
  UserSessionServiceInjected userSessionServiceInjected = Get.find<UserSessionServiceInjected>();
  RxList favoritesProductsIds = RxList();
  // Rx<ScrollController> scrollController = ScrollController().obs;
  // double lastScrollOffset = 0.0;

  RxBool loading = true.obs;

  @override
  Future<void> onInit() async {
    // TODO: implement onInit
    super.onInit();
    // lastScrollOffset = scrollController.value.offset;
    await getProductCategories();
    presentCategoryId.value = "";
    await getAllProductByCategory();
  }

  @override
  void onReady() {
    super.onReady();
    Timer.periodic(Duration(milliseconds: 100), (timer) {
      favoritesProductsIds.value = userSessionServiceInjected.favoris;
      // print("les favoris : "+favoritesProductsIds.toString());
    });
  }

  @override
  void onClose() {
    super.onClose();
    groupThirtySixController.dispose();
  }

  getProductCategories() async {
    final apiClient = ApiClient();
    Map<String, dynamic> parameters = {
      getProductsLimit: 4,
    };

    var response =
        await apiClient.getFromApi(getCategoriesUrl, parameters: parameters);

    if (response["result"] != null) {
      if (response["result"].containsKey("errors")) {
        // appSnackBar("error", "authentication_failed".tr, response["result"]["errors"][0]);
      } else {
        for(var data in response["result"]["data"]){
          categories.add(data);
        }
      }
    } else {

    }
    loading.value = false;

  }

  getAllProductByCategory() async {
    //loading.value = true;

    final apiClient = ApiClient();
    if(lastCategoryId == presentCategoryId.value){
      presentSkip = presentSkip + 6;
    }
    else{
      presentSkip = 0;
    }
    
    Map<String, dynamic> parameters = presentCategoryId.isNotEmpty ? {
      getProductsLimit: 6,
      category: presentCategoryId.value,
      getProductsSkip: presentSkip
    } : {
      getProductsLimit: 6,
      getProductsSkip: presentSkip
    };
    var response =
    await apiClient.getFromApi(categoryId.isNotEmpty ? getProductsByCategoryUrl : getRecentProductUrl, parameters: parameters);

    if (response["result"] != null) {
      if (response["result"].containsKey("errors")) {
        // appSnackBar("error", "authentication_failed".tr, response["result"]["errors"][0]);
      } else {

        if(lastCategoryId == presentCategoryId.value){
          /// add product to list
          for(var data in response["result"]["data"]){
            products.add(data);
          }
        } else{
          /// replace all products with the new list of products
          lastCategoryId = presentCategoryId.value;
          presentSkip = 0;
          products.value = response["result"]["data"];
        }
      }
    } else {}

    loading.value = false;

  }
}
