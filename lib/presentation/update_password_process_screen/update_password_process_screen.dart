import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/presentation/update_password_process_screen/controller/update_password_process_controller.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

import '../../core/utils/size_utils.dart';

class UpdatePasswordProcessScreen
    extends GetWidget<UpdatePasswordProcessController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Activité suspecte détectée', style: TextStyle(color: ColorConstant.whiteA700),),
          backgroundColor: ColorConstant.indigo300,
          centerTitle: true,
          automaticallyImplyLeading: false,
        ),
        body: Container(
          height: double.infinity,
          color: ColorConstant.indigo30019,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Nous avons détecté une activité suspecte sur votre compte. "
                    "Votre compte à été connecté sur un nouvel appareil ou une nouvelle localisation. "
                    "Pour votre sécurité, nous vous prions de suivre ces directives afin de mettre à jour votre mot de passe.",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w300,
                      color: ColorConstant.black900,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 12),
                  ListBody(
                    children: [
                      ListTile(
                        leading: Text("1.",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        title: Text("Retournez sur la page de connexion",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w300)),
                        subtitle: Text(
                            "En tapant sur le bouton 'J\'ai compris' ci-dessous, vous retournerez sur la page de connexion de votre compte",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w300)),
                      ),
                      ListTile(
                        leading: Text("2.",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        title: Text(
                            "Tapez sur 'Cliquez ici' de Mot de passe oublié ",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w300)),
                        subtitle: Text(
                            "En tapant sur ce texte, vous serez redirigez vers la page qui pour permettra de changez votre mot de passe. Après avoir fourni votre numéro de téléphone puis saisir le code de vérification, vous serez redirigez vers la page pour entrer un nouveau mot de passe.",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w300)),
                      ),
                      ListTile(
                        leading: Text("3.",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        title: Text("Créez un nouveau mot de passe sécurisé",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w300)),
                        subtitle: Text(
                            "Assurez-vous que votre nouveau mot de passe est fort et unique. Utilisez une combinaison de lettres majuscules et minuscules, de chiffres et de symboles pour renforcer la sécurité de votre compte.",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w300)),
                      ),
                    ],
                  ),
                  Center(
                    child: CustomButton(
                      height: 54,
                      width: size.width * 0.35,
                      text: "J'ai compris",
                      margin: getMargin(
                        top: 26,
                        bottom: 5,
                      ),
                      variant: ButtonVariant.OutlineIndigo300,
                      fontStyle: ButtonFontStyle.PoppinsBold16Indigo300,
                      alignment: Alignment.center,
                      onTap: () {
                        controller.goToLoginScreen();
                      },
                    ),
                  ),
                  SizedBox(height: 50,)
                ],
              ),
            ),
          ),
        ));
  }
}
