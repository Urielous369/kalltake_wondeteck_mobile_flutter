import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/image_constant.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/chat_screen/controller/chat_controller.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';
import 'package:zpickup_mobile/presentation/chat_screen/widgets/voice_message_widget.dart';
import 'package:zpickup_mobile/presentation/chat_screen/widgets/voice_recorder_widget.dart';

import '../widgets/video_message_widget.dart';
import '../widgets/voice_wave_animation.dart';

class ChatPage extends GetWidget<ChatController> {
  final String discussionId;
  final String discussionTitle;
  final ScrollController _scrollController = ScrollController();

  ChatPage({required this.discussionId, required this.discussionTitle});

  ProfilController profilController = Get.put(ProfilController());

  bool isImageUrl(String content) {
    if (content.isEmpty) return false;

    final imageExtensions = [
      '.png',
      '.jpg',
      '.jpeg',
      '.gif',
      '.bmp',
      '.webp',
      '.svg'
    ];

    final isImageExtension =
        imageExtensions.any((ext) => content.toLowerCase().endsWith(ext));

    final isValidUrl = content.contains('uploads/');

    return isValidUrl && isImageExtension;
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loading.value = true;
      controller.getDiscussionMessagesList(discussionId);
    });

    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorConstant.whiteA700,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios,
              size: 20, color: ColorConstant.indigo300),
          onPressed: () => Get.back(),
        ),
        centerTitle: true,
        title: Text(
          discussionTitle,
          style: TextStyle(
            color: ColorConstant.indigo300,
            fontSize: 20,
          ),
        ),
      ),
      backgroundColor: ColorConstant.whiteA700,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Obx(() {
                if (controller.loading.value) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: ColorConstant.indigo300,
                    ),
                  );
                }

                final messagesList = controller.discussionMessagesList;

                return messagesList.isEmpty
                    ? Center(
                        child: Text('Aucun échanges pour le moment',
                            style: TextStyle(color: ColorConstant.gray500)),
                      )
                    : ListView.builder(
                        controller: _scrollController,
                        reverse: true,
                        padding: EdgeInsets.all(16),
                        itemCount: messagesList.length,
                        itemBuilder: (context, index) {
                          final message = controller.discussionMessagesList[
                              messagesList.length - 1 - index];
                          final isAdmin =
                              message['sender']['user_type'] == 'admin';

                          Widget? dateSeparator;
                          if (index == messagesList.length - 1 ||
                              getDateKey(messagesList[messagesList.length -
                                      1 -
                                      index]['created_at']) !=
                                  getDateKey(messagesList[messagesList.length -
                                      2 -
                                      index]['created_at'])) {
                            dateSeparator = Container(
                              alignment: Alignment.center,
                              margin: EdgeInsets.symmetric(vertical: 16),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color:
                                      ColorConstant.indigo300.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  getMessageDateLabel(message['created_at']),
                                  style: TextStyle(
                                    color: ColorConstant.indigo300,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            );
                          }

                          return Column(
                            children: [
                              if (dateSeparator != null) dateSeparator,
                              Align(
                                alignment: isAdmin
                                    ? Alignment.centerLeft
                                    : Alignment.centerRight,
                                child: Column(
                                  crossAxisAlignment: isAdmin
                                      ? CrossAxisAlignment.start
                                      : CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                      margin: EdgeInsets.symmetric(vertical: 4),
                                      padding: EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: isAdmin
                                            ? Colors.grey[300]
                                            : ColorConstant.indigo300,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      constraints: BoxConstraints(
                                        maxWidth:
                                            MediaQuery.of(context).size.width *
                                                0.7,
                                      ),
                                      child: Column(
                                        crossAxisAlignment: isAdmin
                                            ? CrossAxisAlignment.start
                                            : CrossAxisAlignment.end,
                                        children: [
                                          Row(
                                            mainAxisAlignment: isAdmin
                                                ? MainAxisAlignment.start
                                                : MainAxisAlignment.end,
                                            children: [
                                              if (isAdmin) ...[
                                                CircleAvatar(
                                                  backgroundColor:
                                                      ColorConstant.indigo300,
                                                  backgroundImage: AssetImage(
                                                      ImageConstant.logo),
                                                  radius: 15,
                                                ),
                                                SizedBox(width: 8),
                                                Text(
                                                  "Administrateur KallTake",
                                                  style: TextStyle(
                                                      color: ColorConstant
                                                          .indigo300),
                                                ),
                                              ] else ...[
                                                Text(
                                                  "Vous",
                                                  style: TextStyle(
                                                      color: ColorConstant
                                                          .whiteA700),
                                                ),
                                                SizedBox(width: 8),
                                                profilController.userProfil
                                                                .value[
                                                            "user_profile_image"] !=
                                                        null
                                                    ? CircleAvatar(
                                                        backgroundColor:
                                                            ColorConstant
                                                                .indigo300,
                                                        backgroundImage:
                                                            NetworkImage(
                                                                '$originUrl${profilController.userProfil.value["user_profile_image"]}'),
                                                        radius: 15,
                                                      )
                                                    : profilController
                                                                .userProfil
                                                                .value["zem"] !=
                                                            null
                                                        ? CircleAvatar(
                                                            backgroundColor:
                                                                ColorConstant
                                                                    .indigo300,
                                                            backgroundImage:
                                                                NetworkImage(
                                                                    '$originUrl${profilController.userProfil.value["zem"]["zem_profile_image"]}'),
                                                            radius: 15,
                                                          )
                                                        : SizedBox()
                                              ],
                                            ],
                                          ),
                                          Divider(
                                            color: isAdmin
                                                ? ColorConstant.indigo300
                                                : ColorConstant.whiteA700,
                                          ),
                                          if (message['mediaUrl'] != null) ...[
                                            const SizedBox(height: 8),
                                            if (message['mediaType'] == 'image')
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                child: CachedNetworkImage(
                                                  imageUrl:
                                                      '$originUrl${message['mediaUrl']}',
                                                  width: 200,
                                                  height: 200,
                                                  fit: BoxFit.cover,
                                                  placeholder: (context, url) =>
                                                      Container(
                                                    color: Colors.grey[300],
                                                    child: Center(
                                                        child:
                                                            CircularProgressIndicator()),
                                                  ),
                                                  errorWidget:
                                                      (context, url, error) =>
                                                          Icon(Icons.error),
                                                ),
                                              ),
                                            if (message['mediaType'] == 'video')
                                              VideoMessageWidget(
                                                videoUrl:
                                                    '$originUrl${message['mediaUrl']}',
                                                isAdmin: isAdmin,
                                              ),
                                            if (message['mediaType'] == 'audio')
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 8.0),
                                                child: VoiceMessageWidget(
                                                  audioUrl: message['mediaUrl'],
                                                ),
                                              ),
                                            const SizedBox(height: 8),
                                          ],
                                          if (message['content'] != null &&
                                              message['content']
                                                  .isNotEmpty) ...[
                                            const SizedBox(height: 8),
                                            if (message['mediaUrl'] !=
                                                null) ...[
                                              const SizedBox(height: 8),
                                              if (message['mediaType'] ==
                                                  'image')
                                                ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  child: CachedNetworkImage(
                                                    imageUrl:
                                                        '$originUrl${message['mediaUrl']}',
                                                    width: 200,
                                                    height: 200,
                                                    fit: BoxFit.cover,
                                                    placeholder:
                                                        (context, url) =>
                                                            Container(
                                                      color: Colors.grey[300],
                                                      child: Center(
                                                          child:
                                                              CircularProgressIndicator()),
                                                    ),
                                                    errorWidget:
                                                        (context, url, error) =>
                                                            Icon(Icons.error),
                                                  ),
                                                ),
                                              if (message['mediaType'] ==
                                                  'video')
                                                VideoMessageWidget(
                                                  videoUrl:
                                                      '$originUrl${message['mediaUrl']}',
                                                  isAdmin: isAdmin,
                                                ),
                                              if (message['mediaType'] ==
                                                  'audio')
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 8.0),
                                                  child: VoiceMessageWidget(
                                                    audioUrl:
                                                        message['mediaUrl'],
                                                  ),
                                                ),
                                              const SizedBox(height: 8),
                                            ],
                                            if (message['content'] != null &&
                                                message['content']
                                                    .isNotEmpty) ...[
                                              const SizedBox(height: 8),
                                              Container(
                                                padding: EdgeInsets.all(12),
                                                decoration: BoxDecoration(
                                                  color: isAdmin
                                                      ? Colors.grey[300]
                                                      : Colors.transparent,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: Text(
                                                  message['content'],
                                                  style: TextStyle(
                                                    color: isAdmin
                                                        ? ColorConstant.black900
                                                        : ColorConstant
                                                            .whiteA700,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ],
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 5.0),
                                      child: Text(
                                        getFormattedDateTime(
                                            message['created_at']),
                                        style: TextStyle(
                                            fontStyle: FontStyle.italic,
                                            fontSize: 12,
                                            color: ColorConstant.gray500),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      );
              }),
            ),
            Container(
              decoration: BoxDecoration(
                color: ColorConstant.whiteA700,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    offset: Offset(0, -2),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.add_circle_outline,
                        color: ColorConstant.indigo300,
                      ),
                      onPressed: () =>
                          controller.showMediaPicker(context, discussionId),
                    ),
                    Obx(() {
                      if (controller.isRecording.value) {
                        return Expanded(
                          child: Row(
                            children: [
                              const VoiceWaveAnimation(),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  controller.recordingDuration.value,
                                  style: TextStyle(
                                    color: ColorConstant.indigo300,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () => controller.stopRecording(),
                                icon: Icon(
                                  Icons.stop,
                                  color: ColorConstant.indigo300,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      return Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: controller.messageController,
                                maxLines: null,
                                keyboardType: TextInputType.multiline,
                                textInputAction: TextInputAction.newline,
                                decoration: InputDecoration(
                                  hintText: 'Écrivez votre message...',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(24),
                                    borderSide: BorderSide.none,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[200],
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 5,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 8),
                            controller.hasText.value
                                ? Obx(() => controller.isLoading.value
                                    ? SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: ColorConstant.indigo300,
                                        ),
                                      )
                                    : IconButton(
                                        onPressed: () {
                                          if (controller.messageController.text
                                              .trim()
                                              .isNotEmpty) {
                                            controller.sendMessage(
                                              discussionId,
                                              controller.messageController.text
                                                  .trim(),
                                            );
                                          }
                                        },
                                        icon: Icon(
                                          Icons.send,
                                          color: ColorConstant.indigo300,
                                        ),
                                      ))
                                : IconButton(
                                    onPressed: () {
                                      if (!controller.isRecording.value) {
                                        controller.startRecording();
                                      } else {
                                        controller.stopRecording();
                                      }
                                    },
                                    icon: controller.isRecording.value
                                        ? Icon(
                                            Icons.stop,
                                            color: ColorConstant.indigo300,
                                          )
                                        : Icon(
                                            Icons.mic,
                                            color: ColorConstant.indigo300,
                                          ),
                                  ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
