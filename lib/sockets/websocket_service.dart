import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:get/get.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/controller/accueil_controller.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/controller/accueil_zem_controller.dart';
import 'package:logger/logger.dart';

import '../presentation/zem_client_chat_page/controller/zem_chat_page_controller.dart';

class WebSocketService extends GetxService {
  late IO.Socket socket;
  final RxBool isConnected = false.obs;

  // Remplacez cette URL par l'URL de votre serveur backend
  static String serverUrl = originUrl;

  Future<WebSocketService> init() async {
    try {
      final userSession = Get.find<UserSessionServiceInjected>();

      // Vérification de sécurité
      if (userSession.user == null || !userSession.user_exist.value) {
        print('⚠️ Tentative d\'initialisation du WebSocket sans utilisateur connecté');
        return this;
      }

      final userId = userSession.user["_id"];
      if (userId == null) {
        print('⚠️ UserId non trouvé');
        return this;
      }

      socket = IO.io(serverUrl, <String, dynamic>{
        'transports': ['websocket'],
        'autoConnect': false,
        'reconnection': true,
        'reconnectionAttempts': 5,
        'reconnectionDelay': 1000,
        'query': {'userId': userId},
      });

      // Configuration des événements
      socket.onConnect((_) {
        print('✅ Connecté au serveur WebSocket');
        isConnected.value = true;
      });

      socket.onDisconnect((_) {
        print('❌ Déconnecté du serveur WebSocket');
        isConnected.value = false;
      });

      socket.onError((error) {
        print('❌ Erreur de connexion WebSocket: $error');
        isConnected.value = false;
      });

      // Écouter les réponses du serveur
      socket.on('race_response', (data) {
        print('📥 Réponse reçue du serveur:');
        print('Status: ${data['status']}');
        print('Type: ${data['type']}');
        print('Timestamp: ${data['timestamp']}');
      });

      // Écouter les mises à jour de statut de course
      socket.on('race_status_update', (data) {
        print('📥 Mise à jour de statut de course reçue:');
        if (Get.isRegistered<AccueilController>()) {
          final accueilController = Get.find<AccueilController>();
          accueilController.handleRaceStatusUpdate(data);
        }

      });

      // Écouter les notifications de conducteur disponible
      socket.on('zem_available', (data) {
        print('📥 Notification conducteur disponible reçue:');

        if (Get.isRegistered<AccueilController>()) {
          final accueilController = Get.find<AccueilController>();
          accueilController.handleZemAvailable(data);
        }
      });

      // Écouter les notifications de nouvelle course
      socket.on('new_race', (data) {
        print('📥 Notification nouvelle course reçue:');

        if (Get.isRegistered<AccueilZemController>()) {
          final accueilZemController = Get.find<AccueilZemController>();
          accueilZemController.handleNewRace(data);
        }
      });

      // Écouter les notifications de nouvelle course
      socket.on("race_status_update_zem", (data) {
        print('📥 Notification fro zem:');

        if (Get.isRegistered<AccueilZemController>()) {
          final accueilZemController = Get.find<AccueilZemController>();
          accueilZemController.handleNewRace(data);
        }
      });

      socket.on('new_discussion_message', (data) {
        print('📥 Nouveau message de discussion reçu via WebSocket: $data');
        if (Get.isRegistered<ZemClientChatController>()) {
          final zemClientChatController = Get.find<ZemClientChatController>();
          zemClientChatController.onNewDiscussionMessage(data);
        }
      });

      // Connexion au serveur
      socket.connect();

      return this;
    } catch (e) {
      print('❌ Erreur lors de l\'initialisation du WebSocket: $e');
      rethrow;
    }
  }

  // Méthode pour envoyer un message via WebSocket
  void sendMessageToServierViaSocket(String event, Map<String, dynamic> data) {
    if (socket.connected) {
      print('📤 Envoi du message via WebSocket - Événement: $event, Données: $data');
      socket.emit(event, data);
    } else {
      print('❌ Impossible d\'envoyer le message - WebSocket non connecté');
    }
  }

  void dispose() {
    if (socket.connected) {
      socket.disconnect();
    }
  }
}