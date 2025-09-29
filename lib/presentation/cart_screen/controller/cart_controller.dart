import 'dart:async';
import 'dart:convert';

import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';

import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/cart_screen/models/cart_model.dart';

import '../../../app/getxservice/UserSessionServiceInjected.dart';
import '../../../data/apiClient/api_client.dart';
import '../../../widgets/custom_item_share_position_view.dart';
import '../../cart_validation_screen/models/cart_validation_model.dart';

class CartController extends GetxController {
  Rx<CartModel> cartModelObj = CartModel().obs;
  Rx<CartValidationModel> cartValidationModelObj = CartValidationModel().obs;
  RxDouble subtotal = 0.0.obs;
  RxDouble total = 0.0.obs;
  RxInt deliveryPrice = 0.obs;
  Rx<LatLng> latlng = LatLng(6.3597215599156875, 2.395577391749427).obs;
  Rx<LatLng> latlngCurrent = LatLng(6.3597215599156875, 2.395577391749427).obs;
  final apiClient = ApiClient();

  //loading, empty, with_products, choose_location, pay_now
  RxString step = "loading".obs;

  TextEditingController locationController = TextEditingController();
  TextEditingController indicationController = TextEditingController();
  TextEditingController typePackageController = TextEditingController();
  TextEditingController getPackageDateTimeController = TextEditingController();
  TextEditingController packageDeliveryDateTimeController =
      TextEditingController();
  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();
  dynamic productsOnBasket = [].obs;
  RxString addressName = "".obs;
  RxString addressCityCountry = "".obs;
  List<SelectedListItem> typesPackages = [];
  int productsLength = 0;
  String typePackageSelectedId = "";

  final RoundedLoadingButtonController btnController =
  RoundedLoadingButtonController();

  CartController();

  RxBool loading_share_tos = true.obs;
  dynamic share_tos = [].obs;



  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    print("Cart controller on init");
    getAllProductOnBasketByIds();
    getTypesPackage();
    loadShareTo();
  }

  @override
  Future<void> onReady() async {
    super.onReady();
    currentPosition();
  }

  @override
  void onClose() {
    super.onClose();
  }

  getSubTotal() {
    subtotal.value = 0;
    for (dynamic product in productsOnBasket) {
      subtotal.value += (product[productPrice] *
          userSessionServiceInjected
              .productsOnBasket.value[product[productId]]);
    }
    total.value = subtotal.value + deliveryPrice.value;
  }

  currentPosition() async {
    Position position = await determinePosition();
    print("position " + position.toString());
    latlng.value = LatLng(position.latitude, position.longitude);
  }

  List<String> getProductsOnBasketIdsList() {
    List<String> productsIdsList = [];
    userSessionServiceInjected.productsOnBasket.value
        .forEach((k, v) => productsIdsList.add(k));
    return productsIdsList;
  }

  Future<dynamic> getProductsOnBasket() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final productsString = prefs.getString(prefProductsOnBasket);
    dynamic productsOnBasket = {};
    if (productsString != null) {
      productsOnBasket = jsonDecode(productsString);
    }
    return productsOnBasket;
  }

  getDeliveryPrice() async {
    final apiClient = ApiClient();
    List<String> idsList = getProductsOnBasketIdsList();
    Map<String, dynamic> map = {
      products: idsList,
      latitude: latlng.value.latitude,
      longitude: latlng.value.longitude,
      typePackage: typePackageSelectedId
    };

    var response = await apiClient.postFromApi(customerPricingDelivering, map);

    if (response["result"] != null) {
      if (response["result"].containsKey("errors")) {
        // appSnackBar("error", "authentication_failed".tr, response["result"]["errors"][0]);
      } else {
        deliveryPrice.value = response["result"][deliveringPrice];
      }
    }
  }

  getAllProductOnBasketByIds() async {
    final apiClient = ApiClient();
    Map<String, dynamic> parameters = {
      // getProductsLimit: 6,
    };
    List<String> idsList = getProductsOnBasketIdsList();

    if(idsList.length==0){
      step.value = "empty";
    }else{
      parameters.addAll({productsIds: idsList});

      var response =
      await apiClient.getFromApi(getRecentProductUrl, parameters: parameters);

      if (response["result"] != null) {
        if (!response["result"].containsKey("errors")) {
          productsOnBasket.value = response["result"]["data"];
          getSubTotal();
          total.value = subtotal.value + deliveryPrice.value;
          productsLength = productsOnBasket.length;
          if (productsLength == 0) {
            step.value = "empty";
          } else {
            step.value = "with_products";
          }
        }
      }
    }
  }

  getTypesPackage() async {
    Map<String, dynamic> parameters = {};
    var response =
        await apiClient.getFromApi(typePackagesUrl, parameters: parameters);

    if (response["result"] != null) {
      if (response["result"].containsKey("errors")) {
        // appSnackBar("error", "authentication_failed".tr, response["result"]["errors"][0]);
      } else {
        for (dynamic typePackage in response["result"]["data"]) {
          SelectedListItem s = SelectedListItem(
            name: typePackage[typePackageName],
            value: typePackage[typePackageId],
            isSelected: false,
          );
          typesPackages.add(s);
        }
      }
    }
  }

  removeProductOnBasket({required String productIdd}) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final userSessionServiceInjected = Get.find<UserSessionServiceInjected>();
    List productsOnBasket = await getProductsOnBasket();
    int i = productsOnBasket.length - 1;
    while (i > 0) {
      if (productsOnBasket[i][productId] == productIdd) {
        productsOnBasket.removeAt(i);
        this
            .productsOnBasket
            .removeWhere((product) => product[productId] == productIdd);
        i--;
      }
      i--;
    }
    // this.productsOnBasket.value = productsOnBasket;
    userSessionServiceInjected.productsOnBasket = productsOnBasket;
    final productsString = jsonEncode(productsOnBasket);
    prefs.setString(prefProductsOnBasket, productsString);
    // await getAllProductOnBasketByIds();
  }

  registerOrder() async{
    dynamic map = {
      "products":userSessionServiceInjected.productsOnBasket.value,
      "latitude": latlng.value.latitude,
      "longitude": latlng.value.longitude,
      "latitude_customer": latlngCurrent.value.latitude,
      "longitude_customer": latlngCurrent.value.longitude,
      "type_package": typePackageSelectedId,
      "hour_to_get":getPackageDateTimeController.text,
      "hour_to_deliver":packageDeliveryDateTimeController.text
    };
    var response = await apiClient.postFromApi(ordersUrl, map);
    if(response["result"]!=null){
      appSnackBar("success", "commande".tr, "commande_save".tr);
      userSessionServiceInjected
          .productsOnBasket.value = {};
      saveSharedPref(prefProductsOnBasket, jsonEncode(userSessionServiceInjected
          .productsOnBasket.value));
      Get.offNamedUntil(AppRoutes.accueilScreen, (route) => false);
    }else{
      String error = response["error"]==" " ? (response["error"]=="jwt malformed" ? "not_auth".tr : response["error"]) : "probleme_server".tr;
      appSnackBar("error", "commande".tr, error);
    }
    btnController.stop();
  }
  loadShareTo() async {
    share_tos.value = [];
    var response = await apiClient.getFromApi(sharePositionUrl +
        "?share_to=" +
        userSessionServiceInjected.user["identity"]["_id"]+"&\$sort[createdAt]=-1&\$limit=6");
    share_tos.value.add(
        Container(
            child: Text("send_share_position_empty".tr,
                maxLines: null,
                textAlign: TextAlign.left,
                style: AppStyle
                    .txtMontserratRomanRegular14deepOrange100
                    .copyWith(
                    height:
                    getVerticalSize(2.00))))
    );
    if (response["result"] != null) {
      if (!response["result"].containsKey("errors")) {
        dynamic data = response["result"]["data"];
        if(data.length>0){
          share_tos.value = [];
          for (int i = 0; i < data.length; i++) {
            share_tos.value.add(InkWell(
              child: CustomItemSharePositionView(
                user: data[i]["share_from"],
                latitude: data[i]["latitude"].toString(),
                longitude: data[i]["longitude"].toString(),
                country: data[i]["indication"].toString(),
              ),
              onTap: (){
                latlng.value =
                    LatLng(double.parse(data[i]["latitude"]), double.parse(data[i]["longitude"]));
                getDeliveryPrice();
                locationController.text =
                "${data[i]["latitude"]} ,${data[i]["longitude"]}";
              },
            ));
          }
        }
      }
    }
    loading_share_tos.value = false;

  }


}
