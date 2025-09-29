import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/presentation/inscription_client_infos_screen/controller/inscription_client_infos_controller.dart';

class TermsConditionsWidget extends StatelessWidget {
  InscriptionClientInfosController controller = Get.put(InscriptionClientInfosController());
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
          color: ColorConstant.whiteA700,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20), topRight: Radius.circular(20))),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: height * 0.05,
            decoration: BoxDecoration(
                color: ColorConstant.indigo300,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(18))),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white,
                  ),
                ),
                SizedBox(
                  width: width * 0.08,
                ),
                Text(
                  "Termes et conditions de ZPickup",
                  style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
                  textAlign: TextAlign.center,
                )
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text("Bienvenue sur Zpickup ! En utilisant notre application, vous acceptez les termes et conditions suivants :\n\n"
                      "1 Utilisation de l'application\n\n"
                      " Zpickup est une plateforme permettant de connecter les clients et les chauffeurs pour des services de transport. Toute utilisation abusive, frauduleuse ou contraire aux lois en vigueur est strictement interdite.\n\n"
                      "2 Responsabilités des utilisateurs\n\n"
                      " Vous êtes responsable de fournir des informations exactes lors de votre inscription et de respecter les règles de sécurité pendant les trajets. Zpickup ne peut être tenu responsable des litiges entre clients et chauffeurs.\n\n"
                      "3 Paiements\n\n"
                      " Les paiements des trajets doivent être effectués via les moyens acceptés dans l'application. Tout manquement au paiement pourrait entraîner la suspension de votre compte.\n\n"
                      "4 Données personnelles\n\n"
                      " Zpickup s'engage à protéger vos données personnelles conformément aux lois en vigueur. Pour plus d'informations, veuillez consulter notre politique de confidentialité.\n\n"
                      "5 Modifications des termes\n\n"
                      " Ces termes peuvent être modifiés à tout moment. Vous serez informé des changements importants, et votre utilisation continue de l'application vaudra acceptation des nouvelles conditions.\n\n"
                      "6 Contact\n\n"
                      " Pour toute question ou réclamation, vous pouvez nous contacter via notre support client disponible dans l'application.\n\n", textAlign: TextAlign.justify,),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child:  RoundedLoadingButton(
                    width: size.width * 0.8,
                    height: getSize(50),
                    child: Text("Fermer",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Poppins")),
                    controller: controller.btnController,
                    onPressed: () {
                      Get.back();
                      controller.btnController.stop();
                    },
                    color: ColorConstant.indigo300,
                    borderRadius: 10,
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
