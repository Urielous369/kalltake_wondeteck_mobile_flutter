import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/image_constant.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/presentation/infos_screen/controller/infos_controller.dart';
import 'package:zpickup_mobile/theme/app_decoration.dart';
import 'package:zpickup_mobile/theme/app_style.dart';
import 'package:zpickup_mobile/widgets/custom_image_view.dart';
import 'package:zpickup_mobile/widgets/custom_text_form_field.dart';

class ChangePinCodeBottomsheet extends GetWidget<InfosController> {
  ChangePinCodeBottomsheet({Key? key}) : super(key: key);

  final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: TextStyle(
          fontSize: 20, color: threeColor, fontWeight: FontWeight.w600),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(width: 1.0, color: ColorConstant.indigo3007f),
        ),
      ));

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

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
      height: size.height * 0.45,
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text("Rénitialisation du code pin",
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.left,
                  style: AppStyle.txtPoppinsBold14Red400
                      .copyWith(height: getVerticalSize(1.00))),
              SizedBox(
                height: 20,
              ),
              Text("Veuillez saisir votre nouveau code pin de course",
                  overflow: TextOverflow.clip,
                  textAlign: TextAlign.center,
                  style: AppStyle.txtPoppinsRegular30
                      .copyWith(height: getVerticalSize(1.00))),
              SizedBox(
                height: 20,
              ),
              Padding(
                  padding: getPadding(top: 9),
                  child: Pinput(
                    defaultPinTheme: defaultPinTheme,
                    length: 4,
                    pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                    showCursor: true,
                    onCompleted: (pin) {
                      controller.pinCodeController.text = pin;
                      print("pin " + pin);
                    },
                    validator: (value) {
                      if (value!.isEmpty) {
                        controller.btnController.stop();
                        return "Veuillez saisir un code pin de votre choix afin d'en créer";
                      } else if (value.length < 4) {
                        controller.btnController.stop();
                        return "Le code de vérirification doit être de 4 chiffres";
                      }
                      return null;
                    },
                  )),
              Padding(
                padding: getPadding(top: 35),
                child: RoundedLoadingButton(
                  width: size.width * 0.82,
                  height: getSize(50),
                  child: Text("Valider",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Poppins")),
                  controller: controller.btnController,
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      Navigator.pop(context);
                      await controller.putPinCode();
                    }
                  },
                  color: ColorConstant.indigo300,
                  borderRadius: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
