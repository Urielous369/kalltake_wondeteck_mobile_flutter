import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/chat_screen/controller/chat_controller.dart';
import 'package:zpickup_mobile/widgets/custom_text_form_field.dart';

class ChatScreen extends GetView<ChatController> {
  final TextEditingController messageController = TextEditingController();

  final UserSessionServiceInjected userSessionService =
      Get.find<UserSessionServiceInjected>();

  @override
  Widget build(BuildContext context) {
    // Appeler getDiscussionList au chargement de la page
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getDiscussionList();
    });

    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorConstant.indigo30019,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios,
              size: 20, color: ColorConstant.indigo300),
          onPressed: () => Get.back(),
        ),
        centerTitle: true,
        title: Text(
          'Contactez le support',
          style: TextStyle(
              color: ColorConstant.indigo300,
              fontSize: 20,
              fontWeight: FontWeight.normal),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh, size: 20, color: ColorConstant.indigo300),
            onPressed: () => controller.getDiscussionList(),
          ),
        ],
      ),
      body: Container(
        height: double.infinity,
        color: ColorConstant.indigo30019,
        child: Obx(() {
          if (controller.loading.value) {
            return Center(
              child: CircularProgressIndicator(
                color: ColorConstant.indigo300,
              ),
            );
          }

          final discussionsList = controller.userDiscussionList;

          if (discussionsList.isEmpty) {
            return Center(
              child: Text('Aucune discussion pour le moment',
                  style: TextStyle(color: ColorConstant.gray500)),
            );
          }

          return ListView.builder(
            itemCount: discussionsList.length,
            itemBuilder: (context, index) {
              final userDiscussion = discussionsList[index];
              final isLastItem = index == discussionsList.length - 1;

              return Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      controller.onDiscussionTap(userDiscussion);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 8.0, right: 8.0, bottom: 8.0, top: 8.0),
                      child: Stack(
                        children: [
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: ColorConstant.whiteA700,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      ColorConstant.black900.withOpacity(0.1),
                                  blurRadius: 4,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  userDiscussion['title'],
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight:
                                        userDiscussion['is_open'] == false
                                            ? FontWeight.bold
                                            : FontWeight.w500,
                                    fontStyle:
                                        userDiscussion['is_open'] == false
                                            ? FontStyle.normal
                                            : FontStyle.italic,
                                    color: ColorConstant.black900,
                                  ),
                                ),
                                Text(
                                  'Nombre de messages: ${userDiscussion['messages'].length}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: ColorConstant.gray500,
                                    fontStyle:
                                        userDiscussion['is_open'] == false
                                            ? FontStyle.normal
                                            : FontStyle.italic,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (userDiscussion['is_open'] == false)
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  if (!isLastItem) // Ajouter le Divider seulement si ce n'est pas le dernier élément
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Divider(
                        color: ColorConstant.gray300,
                        height: 1,
                      ),
                    ),
                ],
              );
            },
          );
        }),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: ColorConstant.indigo300,
        onPressed: () {
          final TextEditingController titleController = TextEditingController();

          Get.bottomSheet(
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ColorConstant.whiteA700,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'lbl_new_discussion'.tr,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: ColorConstant.black900,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Get.back(),
                        icon: Icon(
                          Icons.close,
                          color: ColorConstant.gray500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  CustomTextFormField(
                    width: 295,
                    focusNode: FocusNode(),
                    controller: titleController,
                    hintText: 'lbl_title_discussion'.tr,
                    margin: getMargin(
                      left: 13,
                      top: 4,
                    ),
                    textInputAction: TextInputAction.done,
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Get.back(),
                        child: Text(
                          'Annuler',
                          style: TextStyle(
                            color: ColorConstant.gray500,
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          if (titleController.text.trim().isNotEmpty) {
                            controller
                                .createDiscussion(titleController.text.trim());
                          } else {
                            appSnackBar(
                              "error",
                              "msg_title".tr,
                              "title_required".tr,
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorConstant.indigo300,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          'Créer',
                          style: TextStyle(
                            color: ColorConstant.whiteA700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  // Ajouter un padding supplémentaire en bas pour éviter le conflit avec le clavier
                  SizedBox(
                      height: MediaQuery.of(Get.context!).viewInsets.bottom),
                ],
              ),
            ),
            isScrollControlled:
                true, // Permet au bottom sheet de s'ajuster avec le clavier
            backgroundColor: Colors.transparent,
          );
        },
        child: Icon(
          Icons.add,
          color: ColorConstant.whiteA700,
        ),
      ),
    );
  }
}
