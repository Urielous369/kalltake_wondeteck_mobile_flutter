import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/core/utils/responsive_layout.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/sign_out_bottomsheet/controller/sign_out_bottom_sheet_controller.dart';

import '../../../core/utils/size_utils.dart';
import '../../../theme/app_decoration.dart';
import '../../../theme/app_style.dart';
import '../../../widgets/custom_button.dart';

class SignOutBottomSheetScreenForTablet extends StatelessWidget {
  SignOutBottomSheetScreenForTablet({Key? key}) : super(key: key);

  SignOutBottomSheetController signOutBottomSheetController =
  SignOutBottomSheetController();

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
      height: size.height * 0.32,
      child: Column(
        children: [
          Text("lbl_d_connexion".tr,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.left,
              style: AppStyle.txtPoppinsBold14Red400
                  .copyWith(height: getVerticalSize(1.00))),
          SizedBox(
            height: 20,
          ),
          Text("log_out_question".tr,
              overflow: TextOverflow.clip,
              textAlign: TextAlign.center,
              style: AppStyle.txtPoppinsRegular30
                  .copyWith(height: getVerticalSize(1.00))),
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: ResponsiveLayout.isLandscape(context)
                ? MainAxisAlignment.center
                : MainAxisAlignment.spaceEvenly,
            children: [
              CustomButton(
                height: ResponsiveLayout.isLandscape(context) ? 85 : 54,
                width: ResponsiveLayout.isLandscape(context)
                    ? size.width * 0.05
                    : size.width * 0.15,
                text: "no".tr,
                margin: getMargin(
                  top: 26,
                  bottom: 5,
                ),
                variant: ButtonVariant.OutlineBlueGrey800,
                fontStyle: ButtonFontStyle.PoppinsBold16White,
                alignment: Alignment.center,
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              if (ResponsiveLayout.isLandscape(context))...[
                SizedBox(width: width * 0.04,)
              ],
              CustomButton(
                height: ResponsiveLayout.isLandscape(context) ? 85 : 54,
                width: ResponsiveLayout.isLandscape(context)
                    ? size.width * 0.05
                    : size.width * 0.15,
                text: "yes".tr,
                margin: getMargin(
                  top: 26,
                  bottom: 5,
                ),
                variant: ButtonVariant.OutlineIndigo300,
                fontStyle: ButtonFontStyle.PoppinsBold16Indigo300,
                alignment: Alignment.center,
                onTap: () {
                  signOutBottomSheetController.signOut();
                  appSnackBar(
                      "success", "title_msg_succes".tr, "msg_deconnexion".tr);
                },
              )
            ],
          )
        ],
      ),
    );
  }
}
