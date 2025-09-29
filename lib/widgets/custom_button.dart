import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';

class CustomButton extends StatelessWidget {
  CustomButton(
      {this.shape,
      this.padding,
      this.variant,
      this.fontStyle,
      this.alignment,
      this.margin,
      this.onTap,
      this.width,
      this.height,
      this.text,
      this.prefixWidget,
      this.suffixWidget,
      this.isDisabled = false});

  ButtonShape? shape;

  ButtonPadding? padding;

  ButtonVariant? variant;

  ButtonFontStyle? fontStyle;

  Alignment? alignment;

  EdgeInsetsGeometry? margin;

  VoidCallback? onTap;

  double? width;

  double? height;

  String? text;

  Widget? prefixWidget;

  Widget? suffixWidget;

  bool isDisabled;

  @override
  Widget build(BuildContext context) {
    return alignment != null
        ? Align(
            alignment: alignment!,
            child: _buildButtonWidget(),
          )
        : _buildButtonWidget();
  }

  _buildButtonWidget() {
    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: TextButton(
        onPressed: isDisabled ? null : onTap,
        style: _buildTextButtonStyle(),
        child: _buildButtonWithOrWithoutIcon(),
      ),
    );
  }

  _buildButtonWithOrWithoutIcon() {
    if (prefixWidget != null || suffixWidget != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          prefixWidget ?? SizedBox(),
          Text(
            text ?? "",
            textAlign: TextAlign.center,
            style: _setFontStyle(),
          ),
          suffixWidget ?? SizedBox(),
        ],
      );
    } else {
      return Text(
        text ?? "",
        textAlign: TextAlign.center,
        style: _setFontStyle(),
      );
    }
  }

  _buildTextButtonStyle() {
    return TextButton.styleFrom(
      fixedSize: Size(
        getHorizontalSize(width ?? 0),
        getVerticalSize(height ?? 0),
      ),
      padding: _setPadding(),
      backgroundColor: _setColor(),
      side: _setTextButtonBorder(),
      shadowColor: _setTextButtonShadowColor(),
      shape: RoundedRectangleBorder(
        borderRadius: _setBorderRadius(),
      ),
    );
  }

  _setPadding() {
    switch (padding) {
      case ButtonPadding.PaddingAll8:
        return getPadding(
          all: 8,
        );
      case ButtonPadding.PaddingT8:
        return getPadding(
          top: 8,
          right: 8,
          bottom: 8,
        );
      case ButtonPadding.PaddingAll5:
        return getPadding(
          all: 5,
        );
      default:
        return getPadding(
          all: 13,
        );
    }
  }

  _setColor() {
    switch (variant) {
      case ButtonVariant.OutlineIndigo300:
        return ColorConstant.indigo300;
      case ButtonVariant.OutlineBlack90011:
        return ColorConstant.indigo300;
      case ButtonVariant.OutlineBlack90011_1:
        return ColorConstant.whiteA700;
      case ButtonVariant.OutlineRed400:
        return ColorConstant.red400;
      case ButtonVariant.OutlineBlueGrey800:
        return ColorConstant.whiteA70019;
      case ButtonVariant.OutlineBlack90033_1:
        return ColorConstant.teal500;
      case ButtonVariant.FillTeal50026:
        return ColorConstant.teal50026;
      case ButtonVariant.DisabledButton: // Ajout de la couleur pour le bouton désactivé
        return ColorConstant.gray300; // Utilisez votre couleur grise préférée
      default:
        return ColorConstant.indigo300;
    }
  }

  _setTextButtonBorder() {
    switch (variant) {
      case ButtonVariant.OutlineIndigo300:
        return BorderSide(
          color: ColorConstant.indigo300,
          width: getHorizontalSize(
            1.00,
          ),
        );
      case ButtonVariant.OutlineBlueGrey800:
        return BorderSide(
          color: ColorConstant.indigo300,
          width: getHorizontalSize(
            1.00,
          ),
        );
      case ButtonVariant.DisabledButton: // Ajout de la bordure pour le bouton désactivé
        return BorderSide(
          color: ColorConstant.gray400, // Utilisez votre couleur grise préférée
          width: getHorizontalSize(
            1.00,
          ),
        );
      default:
        return null;
    }
  }

  _setTextButtonShadowColor() {
    switch (variant) {
      case ButtonVariant.OutlineIndigo300:
        return ColorConstant.black90033;
      case ButtonVariant.OutlineBlack90011:
        return ColorConstant.black90011;
      case ButtonVariant.OutlineBlack90011_1:
        return ColorConstant.black90011;
      case ButtonVariant.FillTeal50026:
        return null;
      default:
        return ColorConstant.black90033;
    }
  }

  _setBorderRadius() {
    switch (shape) {
      case ButtonShape.RoundedBorder6:
        return BorderRadius.circular(
          getHorizontalSize(
            6.00,
          ),
        );
      case ButtonShape.RoundedBorder5:
        return BorderRadius.circular(
          getHorizontalSize(
            5.00,
          ),
        );
      case ButtonShape.Square:
        return BorderRadius.circular(0);
      default:
        return BorderRadius.circular(
          getHorizontalSize(
            10.00,
          ),
        );
    }
  }

  _setFontStyle() {
    switch (fontStyle) {
      case ButtonFontStyle.PoppinsBold16Indigo300:
        return TextStyle(
          color: ColorConstant.whiteA700,
          fontSize: getFontSize(
            16,
          ),
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w700,
        );
      case ButtonFontStyle.PoppinsBold16White:
        return TextStyle(
          color: ColorConstant.indigo300,
          fontSize: getFontSize(
            16,
          ),
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w700,
        );
      case ButtonFontStyle.PoppinsSemiBold12:
        return TextStyle(
          color: ColorConstant.whiteA700,
          fontSize: getFontSize(
            12,
          ),
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w600,
        );
      case ButtonFontStyle.PoppinsSemiBold12Indigo300:
        return TextStyle(
          color: ColorConstant.indigo300,
          fontSize: getFontSize(
            12,
          ),
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w600,
        );
      case ButtonFontStyle.PoppinsBold12Teal500:
        return TextStyle(
          color: ColorConstant.teal500,
          fontSize: getFontSize(
            12,
          ),
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w700,
        );
      case ButtonFontStyle.PoppinsBold16Grey: // Ajout du style pour le texte du bouton désactivé
        return TextStyle(
          color: ColorConstant.gray500, // Utilisez votre couleur grise préférée
          fontSize: getFontSize(
            16,
          ),
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w700,
        );
      default:
        return TextStyle(
          color: ColorConstant.whiteA700,
          fontSize: getFontSize(
            16,
          ),
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w700,
        );
    }
  }
}

enum ButtonShape {
  Square,
  RoundedBorder10,
  RoundedBorder6,
  RoundedBorder5,
}

enum ButtonPadding { PaddingAll13, PaddingAll8, PaddingT8, PaddingAll5 }

enum ButtonVariant {
  OutlineBlack90033,
  OutlineIndigo300,
  OutlineBlack90011,
  OutlineBlack90011_1,
  OutlineRed400,
  OutlineBlueGrey800,
  OutlineBlack90033_1,
  FillTeal50026,
  DisabledButton,
}

enum ButtonFontStyle {
  PoppinsBold16,
  PoppinsBold16Indigo300,
  PoppinsSemiBold12,
  PoppinsSemiBold12Indigo300,
  PoppinsBold16White,
  PoppinsBold12,
  PoppinsBold12Teal500,
  PoppinsBold16Grey,
}
