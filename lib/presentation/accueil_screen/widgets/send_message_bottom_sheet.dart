import 'package:flutter/material.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/controller/accueil_controller.dart';

class SendMessageBottomSheet extends GetWidget<AccueilController> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String _removeAccents(String text) {
    const Map<String, String> accents = {
      'à': 'a', 'â': 'a', 'ä': 'a',
      'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e',
      'î': 'i', 'ï': 'i',
      'ô': 'o', 'ö': 'o',
      'ù': 'u', 'û': 'u', 'ü': 'u',
      'ç': 'c',
      'À': 'A', 'Â': 'A', 'Ä': 'A',
      'É': 'E', 'È': 'E', 'Ê': 'E', 'Ë': 'E',
      'Î': 'I', 'Ï': 'I',
      'Ô': 'O', 'Ö': 'O',
      'Ù': 'U', 'Û': 'U', 'Ü': 'U',
      'Ç': 'C'
    };
    
    return text.split('').map((char) => accents[char] ?? char).join();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Container(
        height: height * 0.4,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Barre de drag
            Center(
              child: Container(
                margin: EdgeInsets.only(bottom: 16),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            // Titre
            Text(
              'lbl_write_to_zem'.tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: ColorConstant.indigo300,
              ),
            ),
            SizedBox(height: 16),
            // Champ de texte
            TextFormField(
              controller: controller.messageController,
              decoration: InputDecoration(
                hintText: 'lbl_write_message'.tr,
                hintStyle: TextStyle(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: ColorConstant.indigo300),
                ),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              maxLines: 3,
              onChanged: (value) {
                controller.messageController.text = _removeAccents(value);
                controller.messageController.selection = TextSelection.fromPosition(
                  TextPosition(offset: controller.messageController.text.length),
                );
              },
            ),
            SizedBox(height: 16),
            RoundedLoadingButton(
              width: size.width * 0.82,
              height: getSize(50),
              child: Text("lbl_send".tr,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Poppins")),
              controller: controller.btnController,
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  _formKey.currentState!.save();
                  controller.sendMessage();
                }
              },
              color: ColorConstant.indigo300,
              borderRadius: 10,
            ),
          ],
        ),
      ),
    );
  }
}
