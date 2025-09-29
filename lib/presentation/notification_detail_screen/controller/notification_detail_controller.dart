import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/notifications_screen/models/notifications_model.dart';

class NotificationDetailController extends GetxController {
  final Rx<NotificationsModel> notification = Rx<NotificationsModel>(Get.arguments);

  final apiClient = ApiClient();

  RxBool loading = true.obs;

  @override
  void onInit() {
    super.onInit();
  }
}