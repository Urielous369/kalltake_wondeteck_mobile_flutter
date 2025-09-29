import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';

class CustomBottomBarDeliverer extends StatelessWidget {
  CustomBottomBarDeliverer({this.onChanged});

  RxInt selectedIndex = 0.obs;

  List<BottomMenuModel> bottomMenuList = [
    BottomMenuModel(
      icon: ImageConstant.imgGroup32,
      type: BottomBarEnum.Home,
    ),
    BottomMenuModel(
      icon: ImageConstant.imgGroup143,
      type: BottomBarEnum.HistoricOrder,
    ),
    BottomMenuModel(
      icon: ImageConstant.imgGroup31,
      type: BottomBarEnum.Profil,
    )
  ];

  Function(BottomBarEnum)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: ColorConstant.whiteA700,
          // borderRadius: BorderRadius.only(
          //   topLeft: Radius.circular(
          //     getHorizontalSize(
          //       10.00,
          //     ),
          //   ),
          //   topRight: Radius.circular(
          //     getHorizontalSize(
          //       10.00,
          //     ),
          //   ),
          // ),
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          elevation: 0,
          currentIndex: selectedIndex.value,
          type: BottomNavigationBarType.fixed,
          items: List.generate(bottomMenuList.length, (index) {
            return BottomNavigationBarItem(
              icon: CustomImageView(
                svgPath: bottomMenuList[index].icon,
                height: getVerticalSize(
                  23.00,
                ),
                width: getHorizontalSize(
                  26.00,
                ),
                color: ColorConstant.indigo300,
              ),
              // activeIcon: CustomImageView(
              //   svgPath: bottomMenuList[index].icon,
              //   height: getVerticalSize(
              //     24.00,
              //   ),
              //   width: getHorizontalSize(
              //     21.00,
              //   ),
              //   color: ColorConstant.indigo300,
              // ),
              label: '',
            );
          }),
          onTap: (index) {
            selectedIndex.value = index;
            onChanged!(bottomMenuList[index].type);
          },
        ),
      ),
    );
  }
}

enum BottomBarEnum {
  Home,
  HistoricOrder,
  Profil,
}

class BottomMenuModel {
  BottomMenuModel({required this.icon, required this.type});

  String icon;

  BottomBarEnum type;
}

class DefaultWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(10),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Please replace the respective Widget here',
              style: TextStyle(
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
