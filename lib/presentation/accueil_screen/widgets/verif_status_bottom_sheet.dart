import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/theme/app_decoration.dart';
import 'package:zpickup_mobile/theme/app_style.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

class VerifStatusBottomSheet extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onConfirm;
  const VerifStatusBottomSheet({
    Key? key,
    required this.title,
    required this.message,
    required this.onConfirm,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: getPadding(
        left: 29,
        top: 27,
        right: 29,
        bottom: 27,
      ),
      decoration: AppDecoration.fillGray100.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder10,
      ),
      constraints: BoxConstraints(
        maxHeight: size.height * 0.6, // Hauteur maximum
        minHeight: 200, // Hauteur minimum
      ),
      child: IntrinsicHeight(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: ColorConstant.indigo300,
                  fontSize: getFontSize(
                    25,
                  ),
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w700,
                )),
            SizedBox(
              height: 20,
            ),
            Flexible(
              child: Text(message,
                  overflow: TextOverflow.visible,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: ColorConstant.black900,
                    fontSize: getFontSize(
                      22,
                    ),
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                  )),
            ),
            SizedBox(
              height: 20,
            ),
            CustomButton(
              height: 54,
              width: size.width * 0.35,
              text: "Fermer",
              margin: getMargin(
                top: 26,
                bottom: 5,
              ),
              variant: ButtonVariant.OutlineIndigo300,
              fontStyle: ButtonFontStyle.PoppinsBold16Indigo300,
              alignment: Alignment.center,
              onTap: () {
                onConfirm();
              },
            )
          ],
        ),
      ),
    );
  }
}
