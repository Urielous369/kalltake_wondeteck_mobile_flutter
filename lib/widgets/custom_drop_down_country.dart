import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/common_image_view.dart';

import '../data/models/country.dart';

class CustomDropDownCountry extends StatelessWidget {
  CustomDropDownCountry(
      {this.shape,
      this.padding,
      this.variant,
      this.fontStyle,
      this.alignment,
      this.width,
      this.margin,
      this.focusNode,
      this.icon,
      this.hintText,
      this.prefix,
      this.prefixConstraints,
      this.items,
      required this.selected_item,
      this.onChanged,
      this.validator,
        this.onChangedEnable = true,
        this.decorationCustom = null});

  DropDownShape? shape;

  DropDownPadding? padding;

  DropDownVariant? variant;

  DropDownFontStyle2? fontStyle;

  Alignment? alignment;

  double? width;
  bool onChangedEnable;
  EdgeInsetsGeometry? margin;

  FocusNode? focusNode;

  Widget? icon;

  String? hintText;

  Widget? prefix;

  BoxConstraints? prefixConstraints;

  List<Country>? items;

  Country selected_item;

  Function(Country)? onChanged;

  FormFieldValidator<Country>? validator;

  var decorationCustom;

  @override
  Widget build(BuildContext context) {
    return alignment != null
        ? Align(
            alignment: alignment ?? Alignment.center,
            child: _buildDropDownWidget(),
          )
        : _buildDropDownWidget();
  }

  _buildDropDownWidget() {
    return Container(
      width: getHorizontalSize(width ?? 0),
      margin: margin,
      child: DropdownButtonFormField<Country>(
        focusNode: focusNode,
        icon: icon,
        style: _setFontStyle(),
        decoration: decorationCustom==null?_buildDecoration():decorationCustom,
        value: selected_item,
        items: items?.map((Country item) {
          return DropdownMenuItem<Country>(
            value: item,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(
                    getHorizontalSize(
                      14.00,
                    ),
                  ),
                  child: CommonImageView(
                    imagePath: item.image,
                    height: getSize(
                      28.00,
                    ),
                    width: getSize(
                      28.00,
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: getSize(5),),
                Text(
                  item.name,
                  overflow: TextOverflow.ellipsis,
                )
              ],
            ),
          );
        }).toList(),
        onChanged: onChangedEnable ? (value) {
          onChanged!(value!);
        } : null,
        validator: validator,
      ),
    );
  }

  _buildDecoration() {
    return InputDecoration(
      hintText: hintText ?? "",
      hintStyle: _setFontStyle(),
      border: _setBorderStyle(),
      focusedBorder: _setBorderStyle(),
      prefixIcon: prefix,
      prefixIconConstraints: prefixConstraints,
      filled: _setFilled(),
      isDense: true,
      contentPadding: _setPadding(),
    );
  }

  _setFontStyle() {
    switch (fontStyle) {
      case DropDownFontStyle2.MontserratBold12:
        return TextStyle(
          color: ColorConstant.bluegray800,
          fontSize: getFontSize(
            16,
          ),
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w700,
        );
      case DropDownFontStyle2.MontserratRegular14:
        return TextStyle(
          color: ColorConstant.bluegray800,
          fontSize: getFontSize(
            16,
          ),
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w400,
        );
      default:
        return TextStyle(
          color: ColorConstant.bluegray800,
          fontSize: getFontSize(
            14,
          ),
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w400,
        );
    }
  }

  _setOutlineBorderRadius() {
    switch (shape) {
      default:
        return BorderRadius.circular(
          getHorizontalSize(
            10.00,
          ),
        );
    }
  }

  _setBorderStyle() {
    switch (variant) {
      case DropDownVariant.OutlineBluegray80042:
        return OutlineInputBorder(
          borderRadius: _setOutlineBorderRadius(),
          borderSide: BorderSide(
            color: ColorConstant.bluegray80042,
            width: 1,
          ),
        );
      default:
        return OutlineInputBorder(
          borderRadius: _setOutlineBorderRadius(),
          borderSide: BorderSide(
            color: ColorConstant.bluegray80042,
            width: 1,
          ),
        );
    }
  }

  _setFilled() {
    switch (variant) {
      case DropDownVariant.OutlineBluegray80042:
        return false;
      default:
        return false;
    }
  }

  _setPadding() {
    switch (padding) {
      default:
        return getPadding(
          all: 15,
        );
    }
  }
}

enum DropDownShape {
  RoundedBorder10,
}

enum DropDownPadding {
  PaddingAll15,
}

enum DropDownVariant {
  OutlineBluegray80042,
}

enum DropDownFontStyle2 {
  MontserratRegular12,
  MontserratBold12,
  MontserratRegular14,
}
