import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/details_product_screen/models/details_product_model.dart';

import '../../../app/getxservice/UserSessionServiceInjected.dart';

class DetailsProductController extends GetxController {
  Rx<DetailsProductModel> detailsProductModelObj = DetailsProductModel().obs;
  RxInt quantity = 1.obs;
  RxList favoritesProductsIds = RxList();
  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();

  // final cartController = Get.find<CartController>();

  dynamic product = {}.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    print("product " + product.toString());
    product.value = Get.arguments[0];
    int? existing_qty = userSessionServiceInjected.productsOnBasket.value[product.value["_id"]];
    quantity.value = existing_qty==null ? 1 : existing_qty;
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
    quantity.value = 0;
  }

  bool isInBasket(
      {required String productIdd, required List productsOnBasket}) {
    for (dynamic element in productsOnBasket) {
      if (element[productId] == productIdd) return true;
    }
    return false;
  }

  Future<void> addProductToBasket(
      {required String productIdd, required int quantity}) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final userSessionServiceInjected = Get.find<UserSessionServiceInjected>();
    dynamic productsOnBasket = await getProductsOnBasket();
    print(
        "les produits dans le panier before : ${productsOnBasket.toString()}");
    // prefs.clear();
    print("add or update");
    productsOnBasket[productIdd] = quantity;
    print("les produits dans le panier : ${productsOnBasket.toString()}");
    userSessionServiceInjected.productsOnBasket.value = productsOnBasket;
    print(
        "les produits dans le panier pref taille  : ${productsOnBasket.length}");

    final productsString = jsonEncode(productsOnBasket);
    prefs.setString(prefProductsOnBasket, productsString);
    // cartController.getAllProductOnBasketByIds();
    appSnackBar("success", "lbl_d_tails_produit".tr, "product_add".tr);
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
}
