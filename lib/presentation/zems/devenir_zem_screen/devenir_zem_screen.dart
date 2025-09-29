import 'package:flutter/material.dart';
import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/presentation/zems/devenir_zem_screen/controller/devenir_zem_controller.dart';
import 'package:zpickup_mobile/presentation/zems/devenir_zem_screen/widgets/document_upload_widget.dart';
import 'package:zpickup_mobile/widgets/custom_text_form_field.dart';

class BecomeZemView extends GetView<BecomeZemController> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstant.whiteA700,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: ColorConstant.indigo30019,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => controller.previousStep(),
        ),
        title: Text(
          'msg_verif_docs'.tr,
          style: AppStyle.txtPoppinsBold16Black900,
        ),
      ),
      body: Form(
          key: _formKey,
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.only(top: 8.0, left: 14.0, right: 14.0),
                child: Obx(
                  () => LinearProgressIndicator(
                    value: controller.progress,
                    backgroundColor: Colors.grey[200],
                    valueColor:
                        AlwaysStoppedAnimation<Color>(ColorConstant.indigo300),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              Expanded(
                  child: Obx(() => _buildStep(controller.currentStep.value)))
            ],
          )),
    );
  }

  Widget _buildStep(int step) {
    switch (step) {
      case 0:
        return _buildDocumentTypeStep();
      case 1:
        return _buildProfilePhotoStep();
      case 2:
        return _buildFiscalIdStep();
      case 3:
        return _buildResidenceStep();
      case 4:
        return _buildImmatriculationStep();
      default:
        return Container();
    }
  }

  Widget _buildDocumentTypeStep() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('msg_choisir_type_doc'.tr, style: TextStyle(fontSize: 16)),
          SizedBox(height: 16),
          Obx(() => Expanded(
                flex: 30,
                child: ListView(
                  children: [
                    _buildDocumentOption(
                      'lbl_carte_d_identite'.tr,
                      'identity_card',
                    ),
                    SizedBox(height: height * 0.03),
                    _buildDocumentOption(
                      'lbl_carte_cip'.tr,
                      'cip_card',
                    ),
                    SizedBox(height: height * 0.03),
                    _buildDocumentOption(
                      'lbl_passeport'.tr,
                      'passport_card',
                    ),
                    SizedBox(height: height * 0.06),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomImageView(
                          svgPath: ImageConstant.creditCardImg,
                          height: getSize(
                            20.00,
                          ),
                          width: getSize(
                            20.00,
                          ),
                          margin: getMargin(
                            bottom: 20,
                          ),
                        ),
                        CustomTextFormField(
                          width: 295,
                          focusNode: FocusNode(),
                          controller: controller.pieceNumberController,
                          hintText: "lbl_num_piece".tr,
                          margin: getMargin(
                            left: 13,
                            top: 4,
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              controller.btnController.stop();
                              return 'msg_text_num_piece_requis'.tr;
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: height * 0.05),
                    DocumentUploadWidget(
                      imageFile: Get.find<BecomeZemController>().piecePhoto,
                      label: 'Choisissez votre photo',
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Veuillez sélectionner une photo';
                        }
                        return null;
                      },
                    )
                  ],
                ),
              )),
          Spacer(),
          _buildValidateButton(),
        ],
      ),
    );
  }

  Widget _buildProfilePhotoStep() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('lbl_remplir_champs'.tr, style: TextStyle(fontSize: 16)),
          SizedBox(height: size.height * 0.05),
          Obx(() => Expanded(
                flex: 30,
                child: ListView(
                  children: [
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFE5D9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text('lbl_photo_profil_zem'.tr),
                          ),
                          Icon(Icons.info_outline,
                              color: ColorConstant.indigo300),
                        ],
                      ),
                    ),
                    SizedBox(height: size.height * 0.08),
                    DocumentUploadWidget(
                      imageFile: Get.find<BecomeZemController>().profilePhoto,
                      label: 'Choisissez votre photo',
                    ),
                  ],
                ),
              )),
          Spacer(),
          _buildValidateButton(),
        ],
      ),
    );
  }

  Widget _buildFiscalIdStep() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('text_remplir_champs'.tr, style: TextStyle(fontSize: 16)),
          SizedBox(height: size.height * 0.05),
          Obx(() => Expanded(
              flex: 30,
              child: ListView(
                children: [
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0xFFFFE5D9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text('text_identifiant_ifu'.tr),
                        ),
                        Icon(Icons.info_outline,
                            color: ColorConstant.indigo300),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.06),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomImageView(
                        svgPath: ImageConstant.creditCardImg,
                        height: getSize(
                          20.00,
                        ),
                        width: getSize(
                          20.00,
                        ),
                        margin: getMargin(
                          bottom: 20,
                        ),
                      ),
                      CustomTextFormField(
                        width: 295,
                        focusNode: FocusNode(),
                        controller: controller.ifuNumberController,
                        hintText: "lbl_num_piece".tr,
                        margin: getMargin(
                          left: 13,
                          top: 4,
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            controller.btnController.stop();
                            return 'msg_text_num_piece_requis'.tr;
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: size.height * 0.08),
                  DocumentUploadWidget(
                    imageFile:
                        Get.find<BecomeZemController>().fiscalIdentityPhoto,
                    label: 'Choisissez votre photo',
                  )
                ],
              ))),
          Spacer(),
          _buildValidateButton(),
        ],
      ),
    );
  }

  Widget _buildResidenceStep() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('text_remplir_champs_optionnel'.tr,
              style: TextStyle(fontSize: 16)),
          SizedBox(height: size.height * 0.05),
          Obx(() => Expanded(
              flex: 30,
              child: ListView(
                children: [
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0xFFFFE5D9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text('text_attestation_residence'.tr),
                        ),
                        Icon(Icons.info_outline,
                            color: ColorConstant.indigo300),
                      ],
                    ),
                  ),
                  SizedBox(height: size.height * 0.08),
                  DocumentUploadWidget(
                    imageFile: Get.find<BecomeZemController>()
                        .attestationResidencePhoto,
                    label: 'Choisissez votre photo',
                  )
                ],
              ))),
          Spacer(),
          _buildValidateButton(),
        ],
      ),
    );
  }

  Widget _buildImmatriculationStep() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('text_remplir_champs'.tr, style: TextStyle(fontSize: 16)),
          SizedBox(height: size.height * 0.05),
          Obx(() => Expanded(
                flex: 30,
                child: ListView(
                  children: [
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFE5D9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text('text_immatriculation'.tr),
                          ),
                          Icon(Icons.info_outline,
                              color: ColorConstant.indigo300),
                        ],
                      ),
                    ),
                    SizedBox(height: height * 0.06),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomImageView(
                          svgPath: ImageConstant.creditCardImg,
                          height: getSize(
                            20.00,
                          ),
                          width: getSize(
                            20.00,
                          ),
                          margin: getMargin(
                            bottom: 20,
                          ),
                        ),
                        CustomTextFormField(
                          width: 295,
                          focusNode: FocusNode(),
                          controller: controller.plateNumberController,
                          hintText: "lbl_num_piece".tr,
                          margin: getMargin(
                            left: 13,
                            top: 4,
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              controller.btnController.stop();
                              return 'msg_text_num_piece_requis'.tr;
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: size.height * 0.08),
                    DocumentUploadWidget(
                      imageFile: controller.immatriculationPhoto,
                      label: 'Choisissez votre photo',
                    )
                  ],
                ),
              )),
          Spacer(),
          _buildValidateButton(),
        ],
      ),
    );
  }

  Widget _buildDocumentOption(String title, String value) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: controller.selectedDocumentType.value == value
              ? ColorConstant.indigo300
              : Colors.grey[300]!,
        ),
        borderRadius: BorderRadius.circular(8),
        color: controller.selectedDocumentType.value == value
            ? ColorConstant.deepOrange1007f
            : Colors.white,
      ),
      child: RadioListTile<String>(
        title: Text(title),
        value: value,
        groupValue: controller.selectedDocumentType.value,
        onChanged: (newValue) {
          controller.selectedDocumentType.value = newValue!;
        },
        activeColor: ColorConstant.indigo300,
        contentPadding: EdgeInsets.symmetric(horizontal: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  Widget _buildValidateButton() {
  return Container(
    width: double.infinity,
    child: Obx(() => RoundedLoadingButton(
          width: size.width * 0.9,
          height: getSize(50),
          onPressed: controller.isSubmitting.value ? null : () => controller.nextStepOrSubmit(),
          child: Text(
            controller.isLastStep ? 'lbl_soumettre'.tr : 'lbl_valider'.tr,
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.bold,
              fontFamily: "Poppins",
            ),
          ),
          controller: controller.btnController,
          color: ColorConstant.indigo300,
          borderRadius: 10,
        )),
  );
}

  onTapArrowleft13() {
    Get.back();
  }
}
