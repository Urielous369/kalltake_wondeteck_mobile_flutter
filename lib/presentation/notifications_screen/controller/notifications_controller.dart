import 'package:flutter/cupertino.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/notifications_screen/models/notifications_model.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';

class NotificationsController extends GetxService {

  final apiClient = ApiClient();

  ProfilController profileController = Get.put(ProfilController());

  var notificationList = <NotificationsModel>[].obs;

  RxBool loading = true.obs;
  var userId;
  var notificationDatas = {}.obs;

  @override
  void onInit() async {
    super.onInit();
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

  Future<void> markAsRead(notif_id) async {
    Map<String, dynamic> map = {};
    try {
      loading.value = true;
      var response =  await apiClient.patchFromApi('$getUserNotificationUrl' + 'read/$notif_id', map);

      if (response["result"] != null) {
        int index = notificationList.indexWhere((notif) => notif.id == notif_id);
        if (index != -1) {
          var updatedNotification = notificationList[index].copyWith(is_read: true);
          notificationList[index] = updatedNotification;
        }
        if (response["result"].containsKey("errors")) {
          appSnackBar(
              "error", "update_user_failed".tr, response["result"]["errors"][0]);
        }
      } else {
        appSnackBar("error", "update_user_failed".tr, response["error"]);
      }
    } catch (e) {
      debugPrint("error read notification :::::::: ${e.toString()}");
    } finally {
      loading.value = false;
    }
  }
}
