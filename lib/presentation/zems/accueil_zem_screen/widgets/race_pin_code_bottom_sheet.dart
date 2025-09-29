import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:get/get.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/controller/accueil_zem_controller.dart';

class RacePinCodeBottomSheet extends StatefulWidget {

  final Function(String) onRacePinCodeEntered;

  RacePinCodeBottomSheet({required this.onRacePinCodeEntered});

  @override
  State<RacePinCodeBottomSheet> createState() => _RacePinCodeBottomSheetState();
}

class _RacePinCodeBottomSheetState extends State<RacePinCodeBottomSheet> {
  final AccueilZemController controller = Get.put(AccueilZemController());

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

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
   controller.pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Container(
        height: Get.height * 0.3,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: Get.height * 0.05,
                width: double.infinity,
                decoration: BoxDecoration(
                    color: ColorConstant.indigo300,
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(12),
                        topLeft: Radius.circular(12))),
                child: Center(
                  child: Text(
                    'Entrez le code pin de la course',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ),
              ),
              Padding(
                padding: getPadding(top: 9),
                child: Pinput(
                  defaultPinTheme: defaultPinTheme,
                  length: 4,
                  pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                  showCursor: true,
                  onCompleted: (pin) {
                    controller.pinController.text = pin;
                    print("pin " + pin);
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      controller.btnController.stop();
                      return "Veuillez saisir le code pin afficher chez le client afin d'accepter la course";
                    } else if (value.length < 4) {
                      controller.btnController.stop();
                      return "Le code de vérirification doit être de 4 chiffres";
                    }
                    return null;
                  },
                ),
              ),
              Container(
                padding: EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    RoundedLoadingButton(
                      controller: controller.btnController,
                      width: size.width * 0.4,
                      height: getSize(50),
                      onPressed: () {
                        Get.back();
                      },
                      child: Text(
                        'Annuler',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 12.0,
                            fontWeight: FontWeight.w900),
                      ),
                      color: ColorConstant.red400,
                      borderRadius: 10,
                    ),
                    RoundedLoadingButton(
                      width: size.width * 0.4,
                      height: getSize(50),
                      child: Text("Valider",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Poppins")),
                      controller: controller.btnController,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _formKey.currentState!.save();
                          widget.onRacePinCodeEntered(controller.pinController.text);
                          controller.btnController.stop();
                        }
                      },
                      color: ColorConstant.indigo300,
                      borderRadius: 10,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}