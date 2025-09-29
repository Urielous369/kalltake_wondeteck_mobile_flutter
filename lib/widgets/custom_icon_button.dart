import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';

class CustomIconButton extends StatelessWidget {
  CustomIconButton(
      {this.shape,
      this.padding,
      this.variant,
      this.alignment,
      this.margin,
      this.width,
      this.height,
      this.child,
      this.onTap});

  IconButtonShape? shape;

  IconButtonPadding? padding;

  IconButtonVariant? variant;

  Alignment? alignment;

  EdgeInsetsGeometry? margin;

  double? width;

  double? height;

  Widget? child;

  VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return alignment != null
        ? Align(
            alignment: alignment ?? Alignment.center,
            child: _buildIconButtonWidget(),
          )
        : _buildIconButtonWidget();
  }

  _buildIconButtonWidget() {
    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: IconButton(
        iconSize: getSize(height ?? 0),
        padding: EdgeInsets.all(0),
        icon: Container(
          alignment: Alignment.center,
          width: getSize(width ?? 0),
          height: getSize(height ?? 0),
          padding: _setPadding(),
          decoration: _buildDecoration(),
          child: child,
        ),
        onPressed: onTap,
      ),
    );
  }

  _buildDecoration() {
    return BoxDecoration(
      color: _setColor(),
      border: _setBorder(),
      borderRadius: _setBorderRadius(),
    );
  }

  _setPadding() {
    switch (padding) {
      case IconButtonPadding.PaddingAll9:
        return getPadding(
          all: 9,
        );
      default:
        return getPadding(
          all: 4,
        );
    }
  }

  _setColor() {
    switch (variant) {
      case IconButtonVariant.OutlineGray100:
        return ColorConstant.black900;
      case IconButtonVariant.FillLightblueA200:
        return ColorConstant.lightBlueA200;
      case IconButtonVariant.FillRed400:
        return ColorConstant.red400;
      case IconButtonVariant.FillTeal500:
        return ColorConstant.teal500;
      case IconButtonVariant.FillOrange600:
        return ColorConstant.orange600;
      default:
        return ColorConstant.indigo300;
    }
  }

  _setBorder() {
    switch (variant) {
      case IconButtonVariant.OutlineGray100:
        return Border.all(
          color: ColorConstant.gray100,
          width: getHorizontalSize(
            3.00,
          ),
        );
      case IconButtonVariant.FillIndigo300:
      case IconButtonVariant.FillLightblueA200:
      case IconButtonVariant.FillRed400:
      case IconButtonVariant.FillTeal500:
      case IconButtonVariant.FillOrange600:
        return null;
      default:
        return null;
    }
  }

  _setBorderRadius() {
    switch (shape) {
      case IconButtonShape.RoundedBorder15:
        return BorderRadius.circular(
          getHorizontalSize(
            15.00,
          ),
        );
      case IconButtonShape.RoundedBorder10:
        return BorderRadius.circular(
          getHorizontalSize(
            10.00,
          ),
        );
      default:
        return BorderRadius.circular(
          getHorizontalSize(
            3.00,
          ),
        );
    }
  }
}

enum IconButtonShape {
  RoundedBorder3,
  RoundedBorder15,
  RoundedBorder10,
  RoundedBorder5,
  CircleBorder10,
}

enum IconButtonPadding {
  PaddingAll4,
  PaddingAll9,
}

enum IconButtonVariant {
  FillIndigo300,
  OutlineGray100,
  FillLightblueA200,
  FillRed400,
  FillTeal500,
  FillOrange600,
  OutlineIndigo300,
}
