
import 'controller/notifications_controller.dart';
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_image.dart';
import 'package:zpickup_mobile/widgets/app_bar/appbar_title.dart';

class NotificationsScreen extends  StatelessWidget {
  NotificationsController controller = Get.put(NotificationsController());

  @override
  Widget build(BuildContext context) {
    controller.getUserNotifications();
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        title: AppbarTitle(text: "Notifications"),
        backgroundColor: ColorConstant.indigo30019,
        elevation: 0,
        centerTitle: true,
        leading: AppbarImage(
            height: getVerticalSize(12.00),
            width: getHorizontalSize(18.00),
            svgPath: ImageConstant.imgArrowleft,
            margin: getMargin(left: 29, top: 22, bottom: 21),
            onTap: onTapArrowleft17),
        leadingWidth: 47,
      ),
      body: Obx(
        () {
          var notification_list = controller.notificationList;

          if (controller.loading.value) {
            return Container(
              height: double.infinity,
              color: ColorConstant.indigo30019,
              child: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          if (notification_list.isEmpty) {
            return Container(
              height: double.infinity,
              color: ColorConstant.indigo30019,
              child: RefreshIndicator(
                onRefresh: controller.getUserNotifications,
                child: CustomScrollView(
                  slivers: [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Text(
                          "Aucune notifications disponible.",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return Container(
            color: ColorConstant.indigo30019,
            child: RefreshIndicator(
              onRefresh: controller.getUserNotifications,
              child: ListView.builder(
                itemCount: notification_list.length,
                itemBuilder: (context, index) {
                  final notif = notification_list[index];
                  return GestureDetector(
                    onTap: () {
                      controller.markAsRead(notif.id);
                      Get.toNamed(AppRoutes.notificationDetailsScreen,
                          arguments: notif);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Stack(
                        children: [
                          Container(
                            height: 90,
                            padding: getPadding(top: 9, bottom: 9),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.deepPurpleAccent
                                        .withOpacity(0.15),
                                    offset: Offset(1, 3),
                                    blurRadius: 3.0,
                                  )
                                ]),
                            child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 10),
                                    child: Container(
                                      height: 35,
                                      width: 35,
                                      decoration: BoxDecoration(
                                        color: Color(
                                            int.parse("0xFF${notif.color}")),
                                        borderRadius: BorderRadius.circular(50),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(6.0),
                                        child: CustomImageView(
                                          svgPath: ImageConstant
                                              .imgNotificationWhiteA700,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width * 0.04,
                                  ),
                                  Expanded(
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: getPadding(top: 3),
                                                child: Container(
                                                  width:
                                                      getHorizontalSize(252.00),
                                                  child: Text("${notif.title}",
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      textAlign: TextAlign.left,
                                                      style: TextStyle(
                                                        fontSize: 18,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      )),
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            height: 2,
                                          ),
                                          Expanded(
                                              child: Container(
                                                  margin: getMargin(top: 1),
                                                  child: Text("${notif.message}",
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.clip,
                                                      textAlign: TextAlign.left,
                                                      style: TextStyle(
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ))))
                                        ]),
                                  )
                                ]),
                          ),
                          if (!notif.is_read)
                            Positioned(
                              top: 0,
                              right: 0,
                              child: Padding(
                                padding: getPadding(all: 10),
                                child: Container(
                                  height: 8,
                                  width: 8,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(50),
                                    color: ColorConstant.red,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  onTapArrowleft17() {
    Get.back();
  }
}
