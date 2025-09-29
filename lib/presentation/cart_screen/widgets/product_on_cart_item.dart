import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/cart_screen/controller/cart_controller.dart';

import '../../../app/getxservice/UserSessionServiceInjected.dart';

// ignore: must_be_immutable
class ProductOnCartItem extends StatefulWidget {
  ProductOnCartItem(this.product);

  dynamic product;

  @override
  State<ProductOnCartItem> createState() => _ProductOnCartItemState();
}

class _ProductOnCartItemState extends State<ProductOnCartItem> {
  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();
  int quantity = 0;
  final cartController = Get.find<CartController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    quantity = getQuantityWithId(id: widget.product[productId]);
  }

  int getQuantityWithId({required String id}) {
    int? existing_qty = userSessionServiceInjected.productsOnBasket.value[id];
    return existing_qty == null ? 1 : existing_qty;
  }

  increaseOrDecreaseQuantityOfProduct(
      {required String productIdd, required bool isInCrease}) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final userSessionServiceInjected = Get.find<UserSessionServiceInjected>();
    dynamic productsOnBasket = await cartController.getProductsOnBasket();

    if (isInCrease) {
      print("increase");
      userSessionServiceInjected.productsOnBasket.value[productIdd]++;
      quantity = userSessionServiceInjected.productsOnBasket.value[productIdd];
    } else {
      print("decrease");
      if (userSessionServiceInjected.productsOnBasket.value[productIdd] > 1) {
        userSessionServiceInjected.productsOnBasket.value[productIdd]--;
        quantity =
            userSessionServiceInjected.productsOnBasket.value[productIdd];
      }
    }
    productsOnBasket = userSessionServiceInjected.productsOnBasket.value;
    final productsString = jsonEncode(productsOnBasket);
    prefs.setString(prefProductsOnBasket, productsString);
    cartController.getSubTotal();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: getPadding(
        left: 17,
        top: 16,
        right: 17,
        bottom: 16,
      ),
      decoration: AppDecoration.outlineBlack900331.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder10,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomImageView(
            url: originUrl + widget.product["image_cropped"],
            height: getSize(
              90.00,
            ),
            width: getSize(
              90.00,
            ),
            margin: getMargin(
              top: 4,
              bottom: 1,
            ),
          ),
          Padding(
            padding: getPadding(
              left: 22,
              top: 26,
              bottom: 22,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  widget.product[productName],
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.left,
                  style: AppStyle.txtPoppinsRegular16.copyWith(
                    height: getVerticalSize(
                      1.00,
                    ),
                  ),
                ),
                Padding(
                  padding: getPadding(
                    top: 8,
                  ),
                  child: Text(
                    widget.product[productPrice].toString(),
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.left,
                    style: AppStyle.txtPoppinsBold14.copyWith(
                      height: getVerticalSize(
                        1.00,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: getMargin(
              left: 30,
            ),
            padding: getPadding(
              left: 4,
              top: 6,
              right: 4,
              bottom: 6,
            ),
            decoration: AppDecoration.fillWhiteA700.copyWith(
              borderRadius: BorderRadiusStyle.roundedBorder5,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  height: getVerticalSize(
                    24.00,
                  ),
                  width: getHorizontalSize(
                    23.00,
                  ),
                  child: Stack(
                    alignment: Alignment.centerRight,
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Container(
                          height: getSize(
                            23.00,
                          ),
                          width: getSize(
                            23.00,
                          ),
                          decoration: BoxDecoration(
                            color: ColorConstant.deepOrange100,
                            borderRadius: BorderRadius.circular(
                              getHorizontalSize(
                                11.00,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: getPadding(
                            right: 6,
                          ),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                increaseOrDecreaseQuantityOfProduct(
                                    productIdd: widget.product[productId],
                                    isInCrease: false);
                              });
                            },
                            child: Text(
                              "lbl3".tr,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.left,
                              style: AppStyle.txtPoppinsBold16.copyWith(
                                height: getVerticalSize(
                                  1.60,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: getPadding(
                    top: 4,
                    right: 8,
                  ),
                  child: Text(
                    quantity.toString(),
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.left,
                    style: AppStyle.txtPoppinsMedium16.copyWith(
                      height: getVerticalSize(
                        1.00,
                      ),
                    ),
                  ),
                ),
                Container(
                  height: getVerticalSize(
                    24.00,
                  ),
                  width: getHorizontalSize(
                    23.00,
                  ),
                  margin: getMargin(
                    top: 4,
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Container(
                          height: getSize(
                            23.00,
                          ),
                          width: getSize(
                            23.00,
                          ),
                          decoration: BoxDecoration(
                            color: ColorConstant.deepOrange100,
                            borderRadius: BorderRadius.circular(
                              getHorizontalSize(
                                11.00,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              increaseOrDecreaseQuantityOfProduct(
                                  productIdd: widget.product[productId],
                                  isInCrease: true);
                            });
                          },
                          child: Text(
                            "lbl2".tr,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.left,
                            style: AppStyle.txtPoppinsBold16.copyWith(
                              height: getVerticalSize(
                                1.60,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
