import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/controller/accueil_controller.dart';
import 'package:zpickup_mobile/presentation/notifications_screen/models/notifications_model.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';

class NotificationService extends GetxService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final apiClient = ApiClient();

  ProfilController profileController = Get.put(ProfilController());

  var notificationList = [].obs;
  var loading = true.obs;
  var userId;

  Future<NotificationService> init() async {
    await _setupFirebaseListeners();
    return this;
  }

  Future<void> _setupFirebaseListeners() async {
    // Gestion en foreground
    FirebaseMessaging.onMessage.listen(_handleForegroundNotification);
    
    // Gestion quand l'app est en background mais ouverte
    FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundNotification);
    
    // Gestion quand l'app est terminée
    RemoteMessage? initialMessage = await _firebaseMessaging.getInitialMessage();
    if (initialMessage != null) {
      _handleTerminatedNotification(initialMessage);
    }
  }

  void _handleForegroundNotification(RemoteMessage message) {
    _processNotification(message.data);
  }

  void _handleBackgroundNotification(RemoteMessage message) {
    _processNotification(message.data);
  }

  void _handleTerminatedNotification(RemoteMessage message) {
    _processNotification(message.data);
  }

  void _processNotification(Map<String, dynamic> data) {
    final action = data['more_action'];
    final controller = Get.find<AccueilController>();
    
    // Traitement immédiat pour les actions critiques
    if (action == 'zem_before_started' || action == 'zem_before_ended') {
      controller.showInputDialog(action);
    } else {
      controller.allProcessRace(data);
    }
    
    // Mise à jour de la liste des notifications
    getUserNotifications();
  }

  Future<void> getUserNotifications() async {
    userId = profileController.userProfil.value['_id'];
    try {
      loading.value = true;
      var response =
          await apiClient.getFromApi('$getUserNotificationUrl$userId');

      if (response != null &&
          response['result'] != null &&
          response['result'] is List<dynamic>) {
        var notifications = response['result'] as List<dynamic>;

        notificationList.value = notifications.map((notif) => NotificationsModel.fromJson(notif)).toList();
        print("Liste des courses récupérée avec succès : ${notificationList.value}");
      } else {
        print("Erreur : réponse inattendue de l'API -> $response");
      }
    } catch (e) {
      debugPrint("error notification :::::::: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }

  bool hasUnreadNotifications() {
    return notificationList.any((notif) => !notif.is_read);
  }
}