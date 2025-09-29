import 'dart:convert';
import 'dart:io';
import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart' as Dio;
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:http_parser/http_parser.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

class ZemClientChatController extends GetxController {
  ZemClientChatController();

  UserSessionServiceInjected userSessionServiceInjected =
      Get.find<UserSessionServiceInjected>();

  final apiClient = ApiClient();
  final record = AudioRecorder();
  bool _isRecording = false;
  String? _currentRecordingPath;
  Timer? _recordingTimer;
  Duration _recordingDuration = Duration.zero;

  var userID;
  var userZemClientDiscussionList = [].obs;
  var discussionZemClientMessagesList = [].obs;
  var isLoading = false.obs;
  var currentDiscussion = {}.obs;

  RxBool loading = true.obs;
  RxBool isRecording = false.obs;
  RxString recordingTime = "00:00".obs;

  RxString currentZemClientDiscussionId = RxString('');
  RxString currentCourseRef = RxString('');

  var selectedZemClientDiscussionTitle = ''.obs;
  final zemClientMessageController = TextEditingController();
  RxBool isSendingMessage = false.obs;

  @override
  void onReady() {
    super.onReady();
    getZemClientDiscussionList();
    initFirebaseMessagingServices();
  }

  @override
  void onInit() {
    super.onInit();
    zemClientMessageController.addListener(_onTextChanged);
  }

  @override
  void onClose() {
    zemClientMessageController.removeListener(_onTextChanged);
    _stopRecording();
    super.onClose();
  }

  void _onTextChanged() {
    hasText.value = zemClientMessageController.text.isNotEmpty;
  }

  RxBool hasText = false.obs;

  Future<void> getDiscussionIdForCourse(String courseId) async {
    try {
      print("DEBUG: Récupération de l'ID de discussion");
      
      // Récupérer la liste des discussions de l'utilisateur
      var response = await apiClient.getFromApi('$userZemClientDiscussionListUrl');
      print("DEBUG: Réponse de l'API: $response");

      if (response != null && response["result"] != null) {
        List<dynamic> discussions = response["result"];
        print("DEBUG: Nombre de discussions trouvées: ${discussions.length}");

        // Prendre la première discussion disponible
        if (discussions.isNotEmpty) {
          var discussion = discussions[0];
          print("DEBUG: Discussion sélectionnée: $discussion");
          
          currentZemClientDiscussionId.value = discussion['_id'];
          currentCourseRef.value = courseId;
          print("DEBUG: currentZemClientDiscussionId mis à jour: ${currentZemClientDiscussionId.value}");
          print("DEBUG: currentCourseRef mis à jour: ${currentCourseRef.value}");
        } else {
          print("ERREUR: Aucune discussion trouvée");
          appSnackBar("error", "Erreur", "Aucune discussion disponible");
        }
      } else {
        print("ERREUR: Réponse invalide de l'API");
        appSnackBar("error", "Erreur", "Impossible de récupérer les discussions");
      }
    } catch (e) {
      print("ERREUR lors de la récupération de l'ID de discussion: $e");
      appSnackBar("error", "Erreur", "Impossible de récupérer la discussion");
    }
  }

  Future<void> startRecording() async {
    try {
      print("DEBUG: Vérification de l'ID de discussion avant l'enregistrement");
      print("DEBUG: currentZemClientDiscussionId: ${currentZemClientDiscussionId.value}");
      
      if (currentZemClientDiscussionId.value.isEmpty) {
        print("DEBUG: Tentative de récupération de l'ID de discussion");
        await getDiscussionIdForCourse(currentCourseRef.value);
        
        if (currentZemClientDiscussionId.value.isEmpty) {
          print("ERREUR: ID de discussion non disponible après tentative de récupération");
          appSnackBar("error", "Erreur", "ID de discussion non disponible");
          return;
        }
      }

      final location = await getApplicationDocumentsDirectory();
      String name = Uuid().v1();
      if (await record.hasPermission()) {
        await record.start(RecordConfig(), path: location.path+name+'.m4a');
        isRecording.value = true;
        _startRecordingTimer();
        print("DEBUG: Enregistrement démarré pour la discussion: ${currentZemClientDiscussionId.value}");
      } else {
        appSnackBar("error", "Erreur", "Permission d'enregistrement non accordée");
      }
    } catch (e) {
      print("ERREUR lors du démarrage de l'enregistrement: $e");
      appSnackBar("error", "Erreur", "Impossible de démarrer l'enregistrement");
    }
  }

  void _startRecordingTimer() {
    _recordingTimer?.cancel();
    _recordingDuration = Duration.zero;
    _recordingTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      _recordingDuration += Duration(seconds: 1);
      final minutes = _recordingDuration.inMinutes.toString().padLeft(2, '0');
      final seconds = (_recordingDuration.inSeconds % 60).toString().padLeft(2, '0');
      recordingTime.value = '$minutes:$seconds';
    });
  }

  Future<void> stopRecording() async {
    try {
      print("DEBUG: Arrêt de l'enregistrement");
      print("DEBUG: Vérification de l'ID de discussion: ${currentZemClientDiscussionId.value}");
      
      if (currentZemClientDiscussionId.value.isEmpty) {
        print("DEBUG: Tentative de récupération de l'ID de discussion");
        await getDiscussionIdForCourse(currentCourseRef.value);
        
        if (currentZemClientDiscussionId.value.isEmpty) {
          print("ERREUR: ID de discussion non disponible après tentative de récupération");
          appSnackBar("error", "Erreur", "ID de discussion non disponible");
          return;
        }
      }

      String? final_path = await record.stop();
      _currentRecordingPath = final_path;
      isRecording.value = false;
      _stopRecordingTimer();
      print("DEBUG: Enregistrement arrêté, chemin: $_currentRecordingPath");
      
      if (_currentRecordingPath != null && _currentRecordingPath!.isNotEmpty) {
        print("DEBUG: Envoi du fichier audio pour la discussion: ${currentZemClientDiscussionId.value}");
        await sendMedia(currentZemClientDiscussionId.value, File(_currentRecordingPath!));
      } else {
        print("ERREUR: Chemin du fichier audio non disponible");
        appSnackBar("error", "Erreur", "Fichier audio non disponible");
      }
    } catch (e) {
      print("ERREUR lors de l'arrêt de l'enregistrement: $e");
      appSnackBar("error", "Erreur", "Erreur lors de l'arrêt de l'enregistrement");
    }
  }

  Future<void> _stopRecording() async {
    print("DEBUG: Arrêt de l'enregistrement interne");
    _recordingTimer?.cancel();
    await record.stop();
    isRecording.value = false;
    recordingTime.value = "00:00";
    print("DEBUG: Enregistrement arrêté avec succès");
  }

  Future<void> cancelRecording() async {
    await _stopRecording();
    if (_currentRecordingPath != null) {
      try {
        await File(_currentRecordingPath!).delete();
      } catch (e) {
        print('Erreur lors de la suppression du fichier: $e');
      }
      _currentRecordingPath = null;
    }
  }

  void _stopRecordingTimer() {
    _recordingTimer?.cancel();
    _recordingDuration = Duration.zero;
    recordingTime.value = '00:00';
  }

  Future<void> getZemClientDiscussionList() async {
    userID = userSessionServiceInjected.user['_id'];
    print("DEBUG: Récupération de la liste des discussions pour l'utilisateur: $userID");
    print("DEBUG: URL utilisée: $userZemClientDiscussionListUrl");

    try {
      loading.value = true;
      var response = await apiClient.getFromApi('$userZemClientDiscussionListUrl');
      print("DEBUG: Réponse brute de l'API: $response");

      if (response != null && response["result"] != null) {
        if (response["result"] is List) {
          userZemClientDiscussionList.value = response["result"];
          print("DEBUG: Liste des discussions récupérée avec succès: ${userZemClientDiscussionList.value}");
        } else {
          print("DEBUG: Le résultat n'est pas une liste: ${response["result"]}");
        }
        loading.value = false;
      } else {
        print("DEBUG: Réponse invalide ou vide");
        appSnackBar("error", "msg_title".tr, "find_discussions_failed".tr);
      }
    } catch (e) {
      print("DEBUG: Erreur lors de la récupération des discussions: $e");
      appSnackBar("error", "msg_title".tr, e.toString());
      debugPrint("error message for chat :::::::: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }

  Future<void> getZemClientDiscussionMessages(String discussionId) async {
    print("DEBUG: Récupération des messages pour la discussion: $discussionId");
    print("DEBUG: URL utilisée: $zemClientDiscussionMessageUrl$discussionId");

    var response = await apiClient.getFromApi('$zemClientDiscussionMessageUrl$discussionId');

    try {
      loading.value = true;
      if (response != null && response["result"] != null) {
        if (response["result"] is List) {
          discussionZemClientMessagesList.value = response["result"];
          preloadMedia(discussionZemClientMessagesList);
          print("DEBUG: Messages récupérés avec succès: ${discussionZemClientMessagesList.value}");
        } else {
          print("DEBUG: Le résultat n'est pas une liste: ${response["result"]}");
        }
        loading.value = false;
      } else {
        print("DEBUG: Réponse invalide ou vide");
        appSnackBar("error", "msg_title".tr, "find_discussions_failed".tr);
      }
    } catch (e) {
      print("DEBUG: Erreur lors de la récupération des messages: $e");
      appSnackBar("error", "msg_title".tr, e.toString());
      debugPrint("error message for chat :::::::: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }

  Future<Map<String, dynamic>?> findDiscussionByRaceId(String raceId) async {
    print("DEBUG: Recherche de discussion pour la course: $raceId");
    try {
      await getZemClientDiscussionList();
      print("DEBUG: Liste des discussions: ${userZemClientDiscussionList.value}");
      
      for (var discussion in userZemClientDiscussionList) {
        print("DEBUG: Vérification de la discussion: ${discussion['_id']}");
        print("DEBUG: ID de la course dans la discussion: ${discussion['race']['_id']}");
        print("DEBUG: ID de la course recherchée: $raceId");
        
        if (discussion['race']['_id'] == raceId) {
          print("DEBUG: Discussion trouvée!");
          currentDiscussion.value = discussion;
          return discussion;
        }
      }
      print("DEBUG: Aucune discussion trouvée pour cette course");
      return null;
    } catch (e) {
      print("DEBUG: Erreur lors de la recherche de discussion: $e");
      return null;
    }
  }

  Future<void> sendMessage(String discussionId, String content) async {
    print("DEBUG: Envoi d'un message pour la discussion: $discussionId");
    print("DEBUG: Contenu du message: $content");
    print("DEBUG: URL utilisée: $sendMessageToZemClientUrl");

    isSendingMessage.value = true;

    try {
      isLoading.value = true;
      var payload = {
        "discussionId": discussionId,
        "content": content,
        "senderId": userSessionServiceInjected.user['_id']
      };

      print("DEBUG: Payload du message: $payload");

      var response = await apiClient.postFromApi(
        '$sendMessageToZemClientUrl',
        payload,
      );

      print("DEBUG: Réponse de l'API: $response");

      if (response != null && response["result"] != null) {
        print("DEBUG: Message envoyé avec succès");
        await getZemClientDiscussionMessages(discussionId);
        zemClientMessageController.clear();
      } else {
        print("DEBUG: Échec de l'envoi du message");
        appSnackBar("error", "msg_title".tr, "msg_send_message_failed".tr);
      }
    } catch (e) {
      print("DEBUG: Erreur lors de l'envoi du message: $e");
      appSnackBar("error", "msg_title".tr, e.toString());
    } finally {
      isLoading.value = false;
      isSendingMessage.value = false;
    }
  }

  void onNewDiscussionMessage(dynamic data) async {
  final discussionId = data['discussionId'];
  if (currentZemClientDiscussionId.value == discussionId) {
    await getZemClientDiscussionMessages(discussionId);
  }
}

  Future<void> sendMedia(String discussionId, File file) async {
    try {
      isLoading.value = true;
      print("DEBUG: Début de l'upload du média pour la discussion: $discussionId");
      print("DEBUG: Chemin du fichier: ${file.path}");

      if (discussionId.isEmpty) {
        print("ERREUR: ID de discussion vide");
        appSnackBar("error", "Erreur", "ID de discussion non disponible");
        return;
      }

      if (!file.existsSync()) {
        print("ERREUR: Le fichier n'existe pas: ${file.path}");
        throw Exception("Le fichier sélectionné n'existe pas");
      }

      print("DEBUG: Taille du fichier: ${await file.length()} octets");
      final mimeType = lookupMimeType(file.path);
      print("DEBUG: Type MIME détecté: $mimeType");

      String mediaType;
      String uploadEndpoint;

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

        if (uploadResponse == null || uploadResponse['result'] == null) {
          print("ERREUR: Réponse d'upload invalide");
          throw Exception("Réponse d'upload invalide");
        }

        String? mediaUrl;

        if (mediaType == 'image' && uploadResponse['result']['imageUrl'] != null) {
          mediaUrl = uploadResponse['result']['imageUrl'];
          print("DEBUG: URL d'image extraite: $mediaUrl");
        } else if (uploadResponse['result']['mediaUrl'] != null) {
          mediaUrl = uploadResponse['result']['mediaUrl'];
          print("DEBUG: URL de média extraite: $mediaUrl");
        }

        if (mediaUrl == null) {
          print("ERREUR: URL du média non trouvée dans la réponse");
          throw Exception("URL du média non trouvée dans la réponse");
        }

        mediaUrl = mediaUrl.startsWith('/') ? mediaUrl.substring(1) : mediaUrl;
        print("DEBUG: URL du média après traitement: $mediaUrl");

        final messagePayload = {
          'discussionId': discussionId,
          'senderId': userSessionServiceInjected.user['_id'],
          'content': '',
          'mediaType': mediaType,
          'mediaUrl': mediaUrl
        };

        print("DEBUG: Payload du message: $messagePayload");

        final messageResponse = await apiClient.postFromApi(
          '$sendMessageToZemClientUrl',
          messagePayload,
        );

        print("DEBUG: Réponse de l'envoi du message: $messageResponse");

        if (messageResponse['result'] != null) {
          // Vider le cache des messages avant de recharger
          discussionZemClientMessagesList.clear();
          await getZemClientDiscussionMessages(discussionId);
          print("DEBUG: Rafraîchissement des messages réussi");
          
          // Recharger la page après l'envoi d'un message vocal
          if (mediaType == 'audio') {
            print("DEBUG: Rechargement de la page après envoi d'un message vocal");
            // Attendre un peu plus longtemps pour s'assurer que le serveur a traité le fichier
            await Future.delayed(Duration(seconds: 1));
            // Vider à nouveau le cache et recharger
            discussionZemClientMessagesList.clear();
            await getZemClientDiscussionMessages(discussionId);
          }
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

  void showMediaPicker(BuildContext context, String discussionId) {
    print("DEBUG: Affichage du sélecteur de média");
    print("DEBUG: Discussion ID reçu: $discussionId");
    
    if (discussionId.isEmpty) {
      print("ERREUR: ID de discussion vide dans showMediaPicker");
      appSnackBar("error", "Erreur", "ID de discussion non disponible");
      return;
    }

    currentZemClientDiscussionId.value = discussionId;
    print("DEBUG: currentZemClientDiscussionId mis à jour: ${currentZemClientDiscussionId.value}");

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
                title: const Text('Vidéo'),
                onTap: () {
                  Navigator.pop(context);
                  pickVideoFromGallery();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> pickVideoFromGallery() async {
    if (currentZemClientDiscussionId.value.isEmpty) {
      print("ERREUR: ID de discussion non disponible");
      appSnackBar("error", "Erreur", "ID de discussion non disponible");
      return;
    }

    try {
      print("DEBUG: Sélection d'une vidéo depuis la galerie");
      final pickedFile = await ImagePicker().pickVideo(
        source: ImageSource.gallery,
        maxDuration: Duration(minutes: 5),
      );
      
      if (pickedFile != null) {
        print("DEBUG: Vidéo sélectionnée: ${pickedFile.path}");
        await sendMedia(currentZemClientDiscussionId.value, File(pickedFile.path));
      } else {
        print("DEBUG: Aucune vidéo sélectionnée");
      }
    } catch (e) {
      print("ERREUR lors de la sélection de la vidéo: $e");
      appSnackBar("error", "Erreur", e.toString());
    }
  }

  Future<void> pickMediaFromGallery() async {
    if (currentZemClientDiscussionId.value.isEmpty) {
      print("ERREUR: ID de discussion non disponible");
      appSnackBar("error", "Erreur", "ID de discussion non disponible");
      return;
    }

    try {
      final pickedFile = await ImagePicker().pickMedia(
        imageQuality: 70,
        requestFullMetadata: false,
      );
      if (pickedFile != null) {
        await sendMedia(currentZemClientDiscussionId.value, File(pickedFile.path));
      }
    } catch (e) {
      appSnackBar("error", "Erreur", e.toString());
    }
  }

  Future<void> pickMediaFromCamera() async {
    if (currentZemClientDiscussionId.value.isEmpty) {
      print("ERREUR: ID de discussion non disponible");
      appSnackBar("error", "Erreur", "ID de discussion non disponible");
      return;
    }

    try {
      final pickedFile = await ImagePicker().pickImage(
        source: ImageSource.camera,
        imageQuality: 70,
        preferredCameraDevice: CameraDevice.rear,
      );
      if (pickedFile != null) {
        await sendMedia(currentZemClientDiscussionId.value, File(pickedFile.path));
      }
    } catch (e) {
      appSnackBar("error", "Erreur", e.toString());
    }
  }

  Future<void> initFirebaseMessagingServices() async {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (message.data.containsKey('type') &&
          message.data.containsKey('value') &&
          message.data['type'] == 'new_zem_client_message') {
        print('Message ZEM-Client reçu : ${message.data.toString()}');
        processNotification(message.data['type'], message.data['value']);
      }
    });

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  static Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    if (message.data.containsKey('type') &&
        message.data.containsKey('value') &&
        message.data['type'] == 'new_zem_client_message') {
      print('Message ZEM-Client en arrière-plan reçu : ${message.messageId}');
    }
  }

  void processNotification(String type, dynamic value) {
    switch (type) {
      case "new_zem_client_message":
        addMessage(jsonDecode(value));
        break;
      default:
    }
  }

  void addMessage(dynamic msg) {
    discussionZemClientMessagesList.value.add(msg);
    discussionZemClientMessagesList.refresh();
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
}

