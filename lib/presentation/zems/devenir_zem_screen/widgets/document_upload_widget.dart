import 'dart:io';

import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/zems/devenir_zem_screen/controller/devenir_zem_controller.dart';

class DocumentUploadWidget extends StatelessWidget {
  final Rx<File?> imageFile;
  final String label;
  FormFieldValidator<String>? validator;

  DocumentUploadWidget({
    required this.imageFile,
    required this.label,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Appel à la méthode pour afficher le BottomSheet pour choisir une image
        _showImageSourceOptions(context);
      },
      child: Container(
        height: 200,
        width: size.width,
        decoration: BoxDecoration(
            border: Border.all(color: ColorConstant.indigo300),
            borderRadius: BorderRadius.circular(10),
            color: ColorConstant.indigo3004c),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Si une image est sélectionnée, l'afficher derrière l'icône
            Obx(() {
              return imageFile.value != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.file(
                            imageFile.value!,
                            fit: BoxFit.cover,
                          ),
                          // Ajout d'un filtre sombre semi-transparent sur l'image
                          Container(
                            color: Colors.black
                                .withOpacity(0.4), // Semi-transparence
                          ),
                        ],
                      ),
                    )
                  : Container(); // Sinon, on laisse l'espace vide
            }),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.camera_alt,
                    color: ColorConstant.indigo300,
                    size: 27,
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Text(
                    'lbl_choisir_image'.tr,
                    textAlign: TextAlign.center,
                    style:
                        TextStyle(color: ColorConstant.indigo300, fontSize: 18),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Affichage du BottomSheet pour choisir une image
  void _showImageSourceOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(
                  Icons.camera,
                  color: ColorConstant.indigo300,
                ),
                title: Text(
                  'lbl_prendre_photo'.tr,
                  style: TextStyle(
                    color: ColorConstant.indigo300,
                  ),
                ),
                onTap: () {
                  // Prendre une photo et mettre à jour imageFile
                  Get.find<BecomeZemController>()
                      .pickImageFromCamera(imageFile);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.image,
                  color: ColorConstant.indigo300,
                ),
                title: Text(
                  'lbl_galery'.tr,
                  style: TextStyle(
                    color: ColorConstant.indigo300,
                  ),
                ),
                onTap: () {
                  // Choisir une image depuis la galerie et mettre à jour imageFile
                  Get.find<BecomeZemController>()
                      .pickImageFromGallery(imageFile);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
