import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class ZemCustomBottomBar extends StatelessWidget {
  ZemCustomBottomBar({this.onChanged});

  RxInt selectedIndex = 0.obs;

  /*List<ZemBottomMenuModel> bottomMenuList = [
    ZemBottomMenuModel(
      icon: ImageConstant.imgHome,
      type: ZemBottomBarEnum.AccueilZem,
    ),
    ZemBottomMenuModel(
      icon: ImageConstant.imgGroup32,
      type: ZemBottomBarEnum.Story,
    ),
    ZemBottomMenuModel(
      icon: ImageConstant.imgGroup31,
      type: ZemBottomBarEnum.Profil,
    )
  ];*/

  final List<GButton> tabs = [
    GButton(
      icon: Icons.home,
      text: 'Accueil',
      iconColor: ColorConstant.indigo300,
      iconActiveColor: ColorConstant.indigo300,
    ),
    GButton(
      icon: Icons.history,
      text: 'Historique',
      iconColor: ColorConstant.indigo300,
      iconActiveColor: ColorConstant.indigo300,
    ),
    GButton(
      icon: Icons.person,
      text: 'Profil',
      iconColor: ColorConstant.indigo300,
      iconActiveColor: ColorConstant.indigo300,
    ),
  ];

  Function(ZemBottomBarEnum)? onChanged;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          color: ColorConstant.whiteA700,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.only(
            left: 15.0,
            right: 15.0,
            bottom: MediaQuery.of(context).padding.bottom * 0.2,
            top: 8,
          ),
          child: GNav(
            selectedIndex: selectedIndex.value,
            onTabChange: (index) {
              selectedIndex.value = index;
              onChanged!(ZemBottomBarEnum.values[index]);
            },
            tabs: tabs,
            gap: 8,
            activeColor: ColorConstant.indigo300,
            color: ColorConstant.indigo300,
            tabBackgroundColor: ColorConstant.indigo300.withOpacity(0.1),
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            duration: Duration(milliseconds: 400),
          ),
        ),
      ),
    );
  }
}

enum ZemBottomBarEnum {
  AccueilZem,
  Story,
  Profil,
}

// enum DelivererBottomBarEnum {
//   Accueil,
//
//   Profil
// }
class ZemBottomMenuModel {
  ZemBottomMenuModel({required this.icon, required this.type});

  String icon;

  ZemBottomBarEnum type;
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
