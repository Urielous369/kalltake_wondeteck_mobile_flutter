import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/controller/accueil_controller.dart';
import 'package:zpickup_mobile/services/NotifyConntroller.dart';
import 'package:zpickup_mobile/sockets/websocket_service.dart';
import 'package:zpickup_mobile/presentation/connexion_screen/controller/connexion_controller.dart';

import 'app/getxservice/UserSessionServiceInjected.dart';
import 'core/app_export.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get_storage/get_storage.dart';

FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

final notifController = Get.find<NotifyController>();

Future<void> initServices() async {
  // Loads some things at beginning
  await Get.putAsync(() => UserSessionServiceInjected().init());
  // Ne pas initialiser WebSocketService ici
  print("All services started");
}

Future<void> initFirebseServices() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  print("All firebase services started");
}

Future<void> initLocalNotifications() async {
  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('app_icon');

  // Ajouter la configuration pour les actions de notification
  final List<AndroidNotificationAction> actions = [
    AndroidNotificationAction(
      'input_action',
      'Entrer le code',
      inputs: [
        AndroidNotificationActionInput(
          label: 'Code PIN',
          allowFreeFormInput: true,
          choices: [''],
        )
      ],
    ),
  ];

  final AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
    'default_channel',
    'Notifications',
    channelDescription: 'Notifications de l\'application',
    importance: Importance.high,
    priority: Priority.high,
    actions: actions,
  );


  const DarwinInitializationSettings initializationSettingsIOS =
  DarwinInitializationSettings(
    requestSoundPermission: true,
    requestBadgePermission: true,
    requestAlertPermission: true,
  );


  final InitializationSettings initializationSettings =
      InitializationSettings(android: initializationSettingsAndroid, iOS: initializationSettingsIOS,);

  await flutterLocalNotificationsPlugin.initialize(
    initializationSettings,
    onDidReceiveNotificationResponse: onNotificationResponse,
    onDidReceiveBackgroundNotificationResponse: onBackgroundNotificationResponse,
  );
}

// Gérer la réponse de notification en premier plan
void onNotificationResponse(NotificationResponse response) {
  if (response.payload != null) {
    final data = json.decode(response.payload!);

    if (response.actionId == 'input_action') {
      // Récupérer le code PIN saisi
      final String pin = response.input ?? '';
      handlePinCodeInput(pin, data);
    } else {
      // Navigation normale lors du clic sur la notification
      handleNotificationNavigation(data);
    }
  }
}

// Gérer la réponse de notification en arrière-plan
@pragma('vm:entry-point')
void onBackgroundNotificationResponse(NotificationResponse response) async {
  // S'assurer que Firebase est initialisé
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  if (response.payload != null) {
    final data = json.decode(response.payload!);

    if (response.actionId == 'input_action') {
      // Récupérer le code PIN saisi
      final String pin = response.input ?? '';

      // Créer le payload pour la validation
      Map<String, dynamic> payload = {
        "type_action": data['action_type'],
        "code_pin": pin
      };

      // Initialiser les services nécessaires
      await initServices();

      try {
        // Obtenir l'instance du contrôleur
        final accueilController = Get.find<AccueilController>();
        await accueilController.validationByCodePin(payload);
      } catch (e) {
        print("Erreur lors de la validation du code PIN en arrière-plan: $e");
        // Sauvegarder l'action pour la traiter quand l'app sera au premier plan
        await saveActionForLater(payload, data);
      }
    } else {
      // Sauvegarder les données de navigation pour les utiliser quand l'app sera ouverte
      await saveNavigationData(data);
    }
  }
}

// Fonction pour sauvegarder une action à traiter plus tard
Future<void> saveActionForLater(
    Map<String, dynamic> payload, Map<String, dynamic> data) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(
      'pending_action',
      json.encode({
        'payload': payload,
        'data': data,
        'timestamp': DateTime.now().toIso8601String(),
      }));
}

// Fonction pour sauvegarder les données de navigation
Future<void> saveNavigationData(Map<String, dynamic> data) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(
      'navigation_data',
      json.encode({
        'data': data,
        'timestamp': DateTime.now().toIso8601String(),
      }));
}

// Fonction pour gérer la saisie du code PIN
void handlePinCodeInput(String pin, Map<String, dynamic> data) {
  final accueilController = Get.find<AccueilController>();

  Map<String, dynamic> payload = {
    "type_action": data['action_type'],
    "code_pin": pin
  };

  accueilController.validationByCodePin(payload);
}

// Fonction pour gérer la navigation
void handleNotificationNavigation(Map<String, dynamic> data) {
  if (data['screen'] != null) {
    dynamic arguments;
    if (data.containsKey('arguments') && data['arguments'] != null) {
      arguments = data['arguments'];
      if (arguments is String) {
        try {
          arguments = jsonDecode(arguments);
        } catch (e) {}
      }
    }
    Get.toNamed(data['screen'], arguments: arguments);
  }
}

// Modifier la fonction showNotification pour inclure les actions
Future<void> showNotification(RemoteMessage message) async {
  final AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
    'default_channel',
    'Notifications',
    channelDescription: 'Notifications de l\'application',
    importance: Importance.high,
    priority: Priority.high,
    actions: message.data['requires_pin'] == 'true'
        ? [
            AndroidNotificationAction(
              'input_action',
              'Entrer le code',
              inputs: [
                AndroidNotificationActionInput(
                  label: 'Code PIN',
                  allowFreeFormInput: true,
                )
              ],
            ),
          ]
        : null,
  );

  final NotificationDetails platformDetails =
      NotificationDetails(android: androidDetails);

  await flutterLocalNotificationsPlugin.show(
    0,
    message.notification?.title,
    message.notification?.body,
    platformDetails,
    payload: json.encode(message.data),
  );
}

Future<void> initFirebaseMessagingServices() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  await FirebaseMessaging.instance.setAutoInitEnabled(true);

  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

  if (settings.authorizationStatus == AuthorizationStatus.denied) {
    print('Permission denied');
  } else if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    print('Permission granted');
  } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
    print('Provisional permission granted');
  }

  if (await Permission.notification.isDenied) {
    await Permission.notification.request();
  }

  messaging.getToken().then((token) {
    print("FCM Token: $token");
    saveSharedPref(fcmToken, token);
  });


  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    print(
        'Message reçu : ${message.notification?.title}, ${message.notification?.body}');
    print('Message reçu data : ' + message.data.toString());

    notifController.updateMessage(message.notification?.title ?? 'Sans titre');

    showNotification(message);
  });

  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    print(
        'Message ouvert : ${message.notification?.title}, ${message.notification?.body}');
  });

  FirebaseMessaging.onBackgroundMessage(backgroundMessageHandler);

  print("All firebase messaging services started");
}

Future<void> backgroundMessageHandler(RemoteMessage message) async {
  print("Notification en arrière-plan: ${message.notification?.title}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialiser GetStorage
  await GetStorage.init();

  // Configurer l'orientation en fonction du type d'appareil
  final window = WidgetsBinding.instance.window;
  final size = window.physicalSize / window.devicePixelRatio;
  final shortestSide = size.shortestSide;

  if (shortestSide < 600) {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  } else {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseMessaging.onBackgroundMessage(backgroundMessageHandler);

  await initServices();
  Get.put(ConnexionController());

  // Enregistrer le service WebSocket (sans l'initialiser)
  Get.put(WebSocketService());

  await initFirebseServices();
  Get.put(NotifyController());
  await initFirebaseMessagingServices();
  await initLocalNotifications();
  await checkPendingActions();

  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    handleNotificationNavigation(message.data);
  });
  final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
  if (initialMessage != null) {
    handleNotificationNavigation(initialMessage.data);
  }

  LoggerApp.init(kReleaseMode ? LogMode.live : LogMode.debug);



  runApp(MyApp(initialMessage: initialMessage));
}

// Fonction pour vérifier et traiter les actions en attente
Future<void> checkPendingActions() async {
  final prefs = await SharedPreferences.getInstance();

  // Vérifier les actions en attente
  final pendingActionString = prefs.getString('pending_action');
  if (pendingActionString != null) {
    final pendingAction = json.decode(pendingActionString);
    final timestamp = DateTime.parse(pendingAction['timestamp']);

    // Ne traiter que les actions de moins de 5 minutes
    if (DateTime.now().difference(timestamp).inMinutes < 5) {
      try {
        final accueilController = Get.find<AccueilController>();
        await accueilController.validationByCodePin(pendingAction['payload']);
      } catch (e) {
        print("Erreur lors du traitement de l'action en attente: $e");
      }
    }

    // Supprimer l'action en attente
    await prefs.remove('pending_action');
  }

  // Vérifier les données de navigation en attente
  final navigationDataString = prefs.getString('navigation_data');
  if (navigationDataString != null) {
    final navigationData = json.decode(navigationDataString);
    final timestamp = DateTime.parse(navigationData['timestamp']);

    // Ne traiter que les navigations de moins de 5 minutes
    if (DateTime.now().difference(timestamp).inMinutes < 5) {
      handleNotificationNavigation(navigationData['data']);
    }

    // Supprimer les données de navigation
    await prefs.remove('navigation_data');
  }
}

class MyApp extends StatelessWidget {

  final RemoteMessage? initialMessage;

  const MyApp({Key? key, this.initialMessage}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        visualDensity: VisualDensity.standard,
      ),
      translations: AppLocalization(),
      locale: Get.deviceLocale,
      fallbackLocale: Locale('fr', 'FR'),
      title: 'kalltake_mobile',
      initialBinding: InitialBindings(),
      initialRoute: AppRoutes.splashScreen,
      onReady: () {
        // Traiter la navigation initiale après que l'app soit prête
        if (initialMessage != null) {
          Future.delayed(const Duration(seconds: 1), () {
            handleNotificationNavigation(initialMessage!.data);
          });
        }
      },
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('fr', 'FR'),
      ],
      getPages: AppRoutes.pages,
    );
  }
}
