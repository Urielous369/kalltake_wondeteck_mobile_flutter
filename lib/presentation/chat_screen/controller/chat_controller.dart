import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart' as Dio;
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:uuid/uuid.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/chat_screen/page/chat_page.dart';
import 'package:http_parser/http_parser.dart';

class ChatController extends GetxController {
  ChatController();

  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();

  final apiClient = ApiClient();

  var userID;
  var userDiscussionList = [].obs;
  var discussionMessagesList = [].obs;
  var isLoading = false.obs;

  RxBool loading = true.obs;

  RxString currentDiscussionId = RxString('');

  var selectedDiscussionTitle = ''.obs;
  final messageController = TextEditingController();

  final record = AudioRecorder();
  final isRecording = false.obs;
  final hasText = false.obs;
  RxString? recordingPath = RxString('');
  RxString? audioUrl = RxString('');

  Timer? _recordingTimer;
  RxString recordingDuration = '00:00'.obs;
  RxInt recordingSeconds = 0.obs;

  StreamSubscription? _messageSub;

  @override
  void onReady() {
    super.onReady();
    getDiscussionList();
    initFirebaseMessagingServices();
  }

  @override
  void onInit() {
    super.onInit();
    messageController.addListener(_onTextChanged);
  }

  @override
  void onClose() {
    _messageSub?.cancel();
    messageController.removeListener(_onTextChanged);
    //_audioRecorder.dispose();
    super.onClose();
  }

  void _onTextChanged() {
    hasText.value = messageController.text.isNotEmpty;
  }

  Future<void> updateDiscussionStatus(String discussionId) async {
    try {
      var response =
          await apiClient.patchFromApi('$discussionStatusUrl$discussionId', {
        "is_open": true,
      });
      if (response != null && response["result"] != null) {
        // Mettre à jour la liste des discussions pour refléter le changement
        await getDiscussionList();
      }
    } catch (e) {
      debugPrint(
          "Erreur lors de la mise à jour du statut de la discussion : ${e.toString()}");
    }
  }

  // Modifier la méthode existante dans ChatScreen où vous gérez le onTap
  void onDiscussionTap(Map<String, dynamic> discussion) async {
    await updateDiscussionStatus(discussion['id']);
    Get.to(() => ChatPage(
          discussionId: discussion['id'],
          discussionTitle: discussion['title'],
        ));
  }

  Future<void> pickMediaFromGallery() async {
    if (currentDiscussionId.value.isEmpty) return;

    try {
      final pickedFile = await ImagePicker().pickMedia(
        imageQuality: 70,
        requestFullMetadata: false,
      );
      if (pickedFile != null) {
        await sendMedia(currentDiscussionId.value, File(pickedFile.path));
      }
    } catch (e) {
      appSnackBar("error", "Erreur", e.toString());
    }
  }

  Future<void> pickMediaFromCamera() async {
    if (currentDiscussionId.value.isEmpty) return;

    try {
      final pickedFile = await ImagePicker().pickImage(
        source: ImageSource.camera,
        imageQuality: 70,
        preferredCameraDevice: CameraDevice.rear,
      );
      if (pickedFile != null) {
        await sendMedia(currentDiscussionId.value, File(pickedFile.path));
      }
    } catch (e) {
      appSnackBar("error", "Erreur", e.toString());
    }
  }

  Future<void> pickVideoFromGallery() async {
    if (currentDiscussionId.value.isEmpty) return;

    try {
      final pickedFile = await ImagePicker().pickVideo(
        source: ImageSource.gallery,
        maxDuration: const Duration(minutes: 2),
      );
      if (pickedFile != null) {
        await sendMedia(currentDiscussionId.value, File(pickedFile.path));
      }
    } catch (e) {
      appSnackBar("error", "Erreur", e.toString());
    }
  }

  Future<void> pickVideoFromCamera() async {
    if (currentDiscussionId.value.isEmpty) return;

    try {
      final pickedFile = await ImagePicker().pickVideo(
        source: ImageSource.camera,
        maxDuration: const Duration(minutes: 2),
      );
      if (pickedFile != null) {
        await sendMedia(currentDiscussionId.value, File(pickedFile.path));
      }
    } catch (e) {
      appSnackBar("error", "Erreur", e.toString());
    }
  }

  void showMediaPicker(BuildContext context, String discussionId) {
    currentDiscussionId.value = discussionId;

    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: const Text('Galerie'),
                onTap: () {
                  Navigator.pop(context);
                  pickMediaFromGallery();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera_outlined),
                title: const Text('Caméra'),
                onTap: () {
                  Navigator.pop(context);
                  pickMediaFromCamera();
                },
              ),
              ListTile(
                leading: const Icon(Icons.video_library_outlined),
                title: const Text('Vidéo (Galerie)'),
                onTap: () {
                  Navigator.pop(context);
                  pickVideoFromGallery();
                },
              ),
              ListTile(
                leading: const Icon(Icons.videocam_outlined),
                title: const Text('Vidéo (Caméra)'),
                onTap: () {
                  Navigator.pop(context);
                  pickVideoFromCamera();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> getDiscussionList() async {
    userID = userSessionServiceInjected.user['_id'];
    try {
      loading.value = true;
      var response =
          await apiClient.getFromApi('$userDiscussionListUrl$userID');
      if (response != null && response["result"] != null) {
        if (response["result"] is List) {
          userDiscussionList.value = response["result"];
          print("DISCUSSION LIST :::::: ${userDiscussionList.value}");
        }
        loading.value = false;
      } else {
        appSnackBar("error", "msg_title".tr, "find_discussions_failed".tr);
      }
    } catch (e) {
      appSnackBar("error", "msg_title".tr, e.toString());
      debugPrint("error message for chat :::::::: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }

  Future<void> getDiscussionMessagesList(String discussionId) async {
    currentDiscussionId.value = discussionId;
    var response =
        await apiClient.getFromApi('$discussionMessageUrl$discussionId');

    try {
      loading.value = true;
      if (response != null && response["result"] != null) {
        if (response["result"] is List) {
          discussionMessagesList.value = response["result"];
          preloadMedia(discussionMessagesList);
          print(
              "DISCUSSION MESSAGES LIST :::::: ${discussionMessagesList.value}");
        }
        loading.value = false;
      } else {
        appSnackBar("error", "msg_title".tr, "find_discussions_failed".tr);
      }
    } catch (e) {
      appSnackBar("error", "msg_title".tr, e.toString());
    } finally {
      loading.value = false;
    }
  }

  Future<void> sendMessage(String discussionId, String content) async {
    try {
      isLoading.value = true;
      var payload = {"content": content, "discussionId": discussionId};

      var response =
          await apiClient.postFromApi('$sendMessageToAdminUrl', payload);

      if (response != null && response["result"] != null) {
        // Rafraîchir les messages après l'envoi
        await getDiscussionMessagesList(discussionId);
        messageController.clear();
      } else {
        appSnackBar("error", "msg_title".tr, "msg_send_message_failed".tr);
      }
    } catch (e) {
      appSnackBar("error", "msg_title".tr, e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendMedia(String discussionId, File file) async {
    try {
      isLoading.value = true;

      // Vérification du fichier
      if (!file.existsSync()) {
        print("ERREUR: Le fichier n'existe pas: ${file.path}");
        throw Exception("Le fichier sélectionné n'existe pas");
      }

      print("DEBUG: Taille du fichier: ${await file.length()} octets");
      final mimeType = lookupMimeType(file.path);
      print("DEBUG: Type MIME détecté: $mimeType");

      String mediaType;
      String uploadEndpoint;

      // Détermination du type de média
      if (mimeType?.startsWith('image/') ?? false) {
        mediaType = 'image';
        uploadEndpoint = originUrl+'discussions/upload/image';
      } else if (mimeType?.startsWith('video/') ?? false) {
        mediaType = 'video';
        uploadEndpoint = originUrl+'discussions/upload/video';
      } else if (mimeType?.startsWith('audio/') ?? false) {
        mediaType = 'audio';
        uploadEndpoint = originUrl+'discussions/upload/audio';
      } else {
        print("ERREUR: Type MIME non supporté: $mimeType");
        throw Exception('Type de fichier non supporté: ${mimeType ?? "inconnu"}');
      }

      print("DEBUG: Préparation de l'upload pour un fichier de type $mediaType");
      print("DEBUG: Endpoint utilisé: $uploadEndpoint");

      // 1. Préparation et upload du fichier
      final formData = Dio.FormData.fromMap({
        'file': await Dio.MultipartFile.fromFile(
            file.path,
            filename: file.path.split('/').last,
            contentType: MediaType.parse(mimeType ?? 'application/octet-stream')
        )
      });

      print("DEBUG: FormData préparé avec le fichier: ${file.path.split('/').last}");

      try {
        final uploadResponse = await apiClient.postWithFileFromApi(
          uploadEndpoint,
          formData,
        );

        print("DEBUG: Réponse d'upload complète: $uploadResponse");

        // Vérification et extraction de l'URL du média
        String? mediaUrl;

        if (mediaType == 'image' && uploadResponse['result']['imageUrl'] != null) {
          mediaUrl = uploadResponse['result']['imageUrl'];
          print("DEBUG: URL d'image extraite: $mediaUrl");
        }

        if (uploadResponse['result']['mediaUrl'] != null) {
          mediaUrl = uploadResponse['result']['mediaUrl'];
          print("DEBUG: URL de média extraite: $mediaUrl");
        }

        if (mediaUrl == null) {
          throw Exception("URL du média non trouvée dans la réponse");
        }

        // Correction : supprime le '/' initial si présent
        mediaUrl = mediaUrl.startsWith('/') ? mediaUrl.substring(1) : mediaUrl;
        print("DEBUG: URL du média après traitement: $mediaUrl");

        // 2. Création du message avec l'URL
        final messagePayload = {
          'discussionId': discussionId,
          'senderId': userSessionServiceInjected.user['_id'],
          'content': '',
          'mediaType': mediaType,
          'mediaUrl': mediaUrl
        };

        print("DEBUG: Payload du message: $messagePayload");

        final messageResponse = await apiClient.postFromApi(
          '$sendMessageToAdminUrl',
          messagePayload,
        );

        print("DEBUG: Réponse de l'envoi du message: $messageResponse");

        if (messageResponse['result'] != null) {
          // Rafraîchir les messages
          await getDiscussionMessagesList(discussionId);
          
          // Si c'est un message audio, rafraîchir la page
          if (mediaType == 'audio') {
            // Fermer la page actuelle
            Get.back();
            // Rouvrir la page avec les nouveaux messages
            Get.to(() => ChatPage(
              discussionId: discussionId,
              discussionTitle: selectedDiscussionTitle.value,
            ));
          }
          
          print("DEBUG: Rafraîchissement des messages réussi");
        } else {
          print("ERREUR: Échec de l'envoi du message: ${messageResponse['error']}");
          appSnackBar(
              "error",
              "msg_title".tr,
              messageResponse['error'] ?? "msg_send_message_failed".tr
          );
        }
      } catch (uploadError) {
        print("ERREUR lors de l'upload: $uploadError");
        throw uploadError;
      }
    } catch (e) {
      print("ERREUR GÉNÉRALE: $e");
      appSnackBar("error", "msg_title".tr, e.toString());
    } finally {
      isLoading.value = false;
      print("DEBUG: Fin de la fonction sendMedia");
    }
  }


  Future<void> createDiscussion(String title) async {
    try {
      isLoading.value = true;
      var payload = {"title": title};

      var response = await apiClient.postFromApi(createDiscussionUrl, payload);

      if (response != null && response["result"] != null) {
        // Rafraîchir la liste des discussions après la création
        await getDiscussionList();
        Get.back(); // Fermer la boîte de dialogue
        appSnackBar(
            "success", "msg_success".tr, "msg_discussion_created_success".tr);
      } else {
        appSnackBar("error", "msg_title".tr, "msg_create_discussion_failed".tr);
      }
    } catch (e) {
      appSnackBar("error", "msg_title".tr, e.toString());
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> initFirebaseMessagingServices() async {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      // Vérifie si la notification est de type chat avant de la traiter
      if (message.data.containsKey('type') &&
          message.data.containsKey('value') &&
          message.data['type'] == 'new_message') {
        print('Message de chat reçu : ${message.data.toString()}');
        processNotification(message.data['type'], message.data['value']);
      }
    });

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    print("Services de messagerie Firebase initialisés pour le chat");
  }

  static Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    // Vérifie également pour les messages en arrière-plan
    if (message.data.containsKey('type') &&
        message.data.containsKey('value') &&
        message.data['type'] == 'new_message') {
      print('Message de chat en arrière-plan reçu : ${message.messageId}');
    }
  }

  void processNotification(String type, dynamic value) {
    switch (type) {
      case "new_message":
        addMessage(jsonDecode(value));
        break;
      default:
    }
  }

  void addMessage(dynamic msg) {
    discussionMessagesList.value.add(msg);
    discussionMessagesList.refresh();
  }

  void preloadMedia(List<dynamic> messages) {
    for (var message in messages) {
      if (message['mediaUrl'] != null) {
        if (message['mediaType'] == 'image') {
          CachedNetworkImageProvider(message['mediaUrl'])
              .resolve(ImageConfiguration.empty);
        }
      }
    }
  }

  String formatDuration(int seconds) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(seconds ~/ 60);
    final remainingSeconds = twoDigits(seconds % 60);
    return "$minutes:$remainingSeconds";
  }

  void _startRecordingTimer() {
    _recordingTimer?.cancel();
    recordingSeconds.value = 0;
    _recordingTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      recordingSeconds.value++;
      recordingDuration.value = formatDuration(recordingSeconds.value);
    });
  }

  void _stopRecordingTimer() {
    _recordingTimer?.cancel();
    recordingSeconds.value = 0;
    recordingDuration.value = '00:00';
  }

  Future<void> startRecording() async {
    try {
      final location = await getApplicationDocumentsDirectory();
      String name = Uuid().v1();
      if (await record.hasPermission()) {
        await record.start(RecordConfig(), path: location.path+name+'.m4a');
        isRecording.value = true;
        _startRecordingTimer();
        print("Recording started");
      } else {
        appSnackBar("error", "Erreur", "Permission d'enregistrement non accordée");
      }
    } catch (e) {
      appSnackBar("error", "Erreur", "Impossible de démarrer l'enregistrement");
    }
  }

  Future<void> stopRecording() async {
    try {
      String? final_path = await record.stop();
      recordingPath?.value = final_path!;
      isRecording.value = false;
      _stopRecordingTimer();
      print("Recording stopped");
      
      if (recordingPath?.value != null && recordingPath!.value.isNotEmpty) {
        print("Current Discussion ID: ${currentDiscussionId.value}");
        if (currentDiscussionId.value.isEmpty) {
          appSnackBar("error", "Erreur", "ID de discussion non disponible");
          return;
        }
        await sendMedia(currentDiscussionId.value, File(recordingPath!.value));
      }
    } catch (e) {
      print("Error stopping recording: $e");
      appSnackBar("error", "Erreur", "Erreur lors de l'arrêt de l'enregistrement");
    }
  }
}
