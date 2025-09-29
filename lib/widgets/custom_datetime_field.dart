import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:zpickup_mobile/core/app_export.dart';

import 'package:datetime_picker_formfield_new/datetime_picker_formfield.dart';

class CustomDateTimeField extends StatelessWidget {
  CustomDateTimeField({this.dateTimeController,
    this.width,
    this.labelText,
    this.maxLines,
    this.padding,
    this.shape,
    this.variant,
    this.fontStyle,
    this.hintText,
  });

  TextFormFieldPadding? padding;

  TextFormFieldShape? shape;

  TextFormFieldVariant? variant;

  int? maxLines;

  TextFormFieldFontStyle? fontStyle;

  String? hintText;

  final format = DateFormat("yyyy-MM-dd HH:mm:ss");
  TextEditingController? dateTimeController;
  double? width;
  String? labelText;

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      width: getHorizontalSize(width ?? 0),
      child: DateTimeField(
        format: format,
        controller: dateTimeController,
        validator: (value) {
          return value == null || value == ""
              ? "Ce champs est obligatoire"
              : null;
        },
        maxLines: maxLines ?? 1,
        decoration: _buildDecoration(),
        onShowPicker: (context, currentValue) async {
          final date = await showDatePicker(
              context: context,
              firstDate: DateTime(1900),
              initialDate: currentValue ?? DateTime.now(),
              lastDate: DateTime(2100));
          if (date != null) {
            final time = await showTimePicker(
              context: context,
              initialTime:
                  TimeOfDay.fromDateTime(currentValue ?? DateTime.now()),
            );
            return DateTimeField.combine(date, time);
          } else {
            return currentValue;
          }
        },
      ),
    );
  }

  _buildDecoration() {
    return InputDecoration(
      hintText: hintText ?? "",
      hintStyle: _setFontStyle(),
      border: _setBorderStyle(),
      enabledBorder: _setBorderStyle(),
      focusedBorder: _setBorderStyle(),
      disabledBorder: _setBorderStyle(),
      errorBorder: _setBorderStyle(),
      fillColor: _setFillColor(),
      filled: _setFilled(),
      isDense: true,
      contentPadding: _setPadding(),
    );
  }

  _setFontStyle() {
    switch (fontStyle) {
      case TextFormFieldFontStyle.PoppinsBold12:
        return TextStyle(
          color: ColorConstant.whiteA700,
          fontSize: getFontSize(
            12,
          ),
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w700,
        );
      default:
        return TextStyle(
          color: ColorConstant.black900,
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
        return BorderRadius.only(
          topLeft: Radius.circular(
            getHorizontalSize(
              10.00,
            ),
          ),
          topRight: Radius.circular(
            getHorizontalSize(
              10.00,
            ),
          ),
          bottomLeft: Radius.circular(
            getHorizontalSize(
              0.00,
            ),
          ),
          bottomRight: Radius.circular(
            getHorizontalSize(
              0.00,
            ),
          ),
        );
    }
  }

  _setBorderStyle() {
    switch (variant) {
      case TextFormFieldVariant.FillIndigo300:
        return OutlineInputBorder(
          borderRadius: _setOutlineBorderRadius(),
          borderSide: BorderSide.none,
        );
      case TextFormFieldVariant.None:
        return InputBorder.none;
      default:
        return UnderlineInputBorder(
          borderSide: BorderSide(
            color: ColorConstant.indigo3007f,
          ),
        );
    }
  }

  _setFillColor() {
    switch (variant) {
      case TextFormFieldVariant.FillIndigo300:
        return ColorConstant.indigo300;
      default:
        return null;
    }
  }

  _setFilled() {
    switch (variant) {
      case TextFormFieldVariant.UnderLineIndigo3007f:
        return false;
      case TextFormFieldVariant.FillIndigo300:
        return true;
      case TextFormFieldVariant.None:
        return false;
      default:
        return false;
    }
  }

  _setPadding() {
    switch (padding) {
      default:
        return getPadding(
          all: 5,
        );
    }
  }
}

enum TextFormFieldPadding {
  PaddingAll5,
}

enum TextFormFieldShape {
  CustomBorderTL10,
}

enum TextFormFieldVariant {
  None,
  UnderLineIndigo3007f,
  FillIndigo300,
}

enum TextFormFieldFontStyle {
  PoppinsRegular14,
  PoppinsBold12,
}
