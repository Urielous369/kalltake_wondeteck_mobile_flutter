import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';

class CustomAppBar extends StatelessWidget {
  CustomAppBar(
      {required this.height,
      this.styleType,
      this.leadingWidth,
      this.leading,
      this.title,
      this.centerTitle,
      this.actions,
      this.backgroundColor});

  double height;

  Style? styleType;

  double? leadingWidth;

  Widget? leading;

  Widget? title;

  bool? centerTitle;

  List<Widget>? actions;

  Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      toolbarHeight: height,
      automaticallyImplyLeading: false,
      backgroundColor: backgroundColor ?? Colors.transparent,
      flexibleSpace: _getStyle(),
      leadingWidth: leadingWidth ?? 0,
      leading: leading,
      title: title,
      titleSpacing: 0,
      centerTitle: centerTitle ?? false,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size(
        size.width,
        height,
      );

  _getStyle() {
    switch (styleType) {
      case Style.bgFillIndigo30019:
        return Container(
          height: getVerticalSize(
            100.00,
          ),
          width: size.width,
          decoration: BoxDecoration(
            color: ColorConstant.indigo30019,
          ),
        );
      case Style.bgFillIndigo300:
        return Container(
          height: getVerticalSize(
            50.00,
          ),
          width: size.width,
          decoration: BoxDecoration(
            color: ColorConstant.indigo300,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(
                getHorizontalSize(
                  30.00,
                ),
              ),
              topRight: Radius.circular(
                getHorizontalSize(
                  30.00,
                ),
              ),
            ),
          ),
        );
      default:
        return null;
    }
  }
}

enum Style {
  bgFillIndigo30019,
  bgFillIndigo300,
}
