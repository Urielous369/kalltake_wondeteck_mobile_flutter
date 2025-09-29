import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/core/utils/image_constant.dart';
import 'package:zpickup_mobile/core/utils/size_utils.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/notifications_screen/controller/notifications_controller.dart';
import 'package:zpickup_mobile/presentation/race_history_screen/model/race_history_model.dart';
import 'package:zpickup_mobile/presentation/zems/zem_race_history_screen/controller/zem_race_history_controller.dart';
import 'package:zpickup_mobile/presentation/zems/zem_race_history_screen/widgets/race_detail_bottom_sheet_page.dart';
import 'package:zpickup_mobile/routes/app_routes.dart';
import 'package:zpickup_mobile/widgets/custom_drawer.dart';
import 'package:zpickup_mobile/widgets/custom_image_view.dart';

class ZemRaceHistoryScreen extends StatelessWidget {
  NotificationsController notifController = Get.find<NotificationsController>();
  ZemRaceHistoryController controller = Get.find<ZemRaceHistoryController>();

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final filteredZemRaces = <RaceHistoryModel>[].obs;

  @override
  Widget build(BuildContext context) {
    if (filteredZemRaces.isEmpty) {
      filteredZemRaces.value = controller.zemRaceList;
    }

    controller.fetchZemRace();

    return Scaffold(
      key: _scaffoldKey,
      drawer: CustomDrawer(),
      appBar: AppBar(
        backgroundColor: ColorConstant.indigo30019,
        centerTitle: true,
        elevation: 0,
        leading: InkWell(
            onTap: () {
              _scaffoldKey.currentState?.openDrawer();
            },
            child: Icon(
              Icons.menu_rounded,
              color: ColorConstant.indigo300,
            )),
        title: CustomImageView(
          imagePath: ImageConstant.imgZpickuplogo2,
          height: 25,
          fit: BoxFit.cover,
        ),
        actions: [
          Stack(
            children: [
              InkWell(
                onTap: () {
                  Get.toNamed(AppRoutes.notificationsScreen);
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 12.0),
                  child: Icon(
                    Icons.notifications_none_rounded,
                    color: ColorConstant.indigo300,
                  ),
                ),
              ),
              Obx(() {
                bool hasUnreadNotifications = notifController.notificationList
                    .any((notif) => !notif.is_read);

                return hasUnreadNotifications
                    ? Positioned(
                        right: 12,
                        bottom: 12,
                        child: Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                              color: ColorConstant.deepRed,
                              borderRadius: BorderRadius.circular(50)),
                        ),
                      )
                    : SizedBox.shrink();
              }),
            ],
          ),
        ],
      ),
      body: Container(
        color: ColorConstant.indigo30019,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                height: height * 0.055,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: ColorConstant.whiteA700,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 4.0, left: 8.0),
                  child: TextField(
                    onChanged: (query) {
                      // Filtrage de la liste
                      filteredZemRaces.value = controller.zemRaceList
                          .where((race) => race.reference
                              .toLowerCase()
                              .contains(query.toLowerCase()))
                          .toList();
                    },
                    decoration: InputDecoration(
                        suffixIcon: Padding(
                            padding: const EdgeInsets.only(right: 15.0),
                            child: Icon(
                              Icons.search_rounded,
                              color: ColorConstant.indigo300,
                            )),
                        border: InputBorder.none,
                        hintText: "lbl_rechercher".tr,
                        hintStyle: TextStyle(color: ColorConstant.gray500)),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Text(
                "lbl_mes_courses".tr,
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16.0),
              ),
            ),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return Center(child: CircularProgressIndicator());
                }
                if (filteredZemRaces.isEmpty) {
                  return RefreshIndicator(
                    onRefresh: controller.fetchZemRace,
                    child: CustomScrollView(
                      slivers: [
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(
                            child: Text(
                              "lbl_aucune_course".tr,
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return RefreshIndicator(
                  onRefresh: controller.fetchZemRace,
                  child: ListView.builder(
                    itemCount: filteredZemRaces.length,
                    itemBuilder: (context, index) {
                      final race = filteredZemRaces[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 12.0),
                        child: InkWell(
                          child: _buildRaceCardWidget(race),
                          onTap: () async {
                            // controller.availableRaceInfos.value=race;
                            Get.bottomSheet(
                              RaceDetailBottomSheetPage(
                                race: controller.racesList[index],
                              ),
                              isScrollControlled: true,
                              enableDrag: false,
                            );
                          },
                        ),
                      );
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Container _buildRaceCardWidget(RaceHistoryModel race) {
    return Container(
      decoration: BoxDecoration(
          color: ColorConstant.whiteA700,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.deepPurpleAccent.withOpacity(0.15),
              offset: Offset(1, 5),
              blurRadius: 5.0,
            )
          ]),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header container
          Container(
            height: height * 0.04,
            width: double.infinity,
            decoration: BoxDecoration(
              color: ColorConstant.indigo300, // Indigo 300
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(12),
                topLeft: Radius.circular(12),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    child: Row(
                      children: [
                        Text(
                          'lbl_course'.tr,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(
                          width: width * 0.03,
                        ),
                        Text(
                          'N° ${race.reference}',
                          style: const TextStyle(
                              fontSize: 14, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: width * 0.04),
                    child: badgetStatus(race.status),
                  )
                ],
              ),
            ),
          ),
          SizedBox(height: height * 0.01),
          // Main content
          Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: size.width * 0.75,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                race.zem_bonus.toString() + " XOF",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: height * 0.010,
                          ),
                          Container(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.accessibility,
                                      size: 20,
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: Text(
                                        race.street_start +
                                            " · " +
                                            race.locality_start,
                                        style: TextStyle(
                                            color: ColorConstant.indigo300,
                                            fontSize: 15.0,
                                            fontWeight: FontWeight.normal),
                                        overflow: TextOverflow.clip,
                                        maxLines: 1,
                                      ),
                                    )
                                  ],
                                ),
                                Container(
                                  margin: EdgeInsets.only(left: 8),
                                  width: 3,
                                  height: 10,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.black,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.home,
                                      size: 20,
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: Text(
                                        race.street_end +
                                            " · " +
                                            race.locality_end,
                                        style: TextStyle(
                                            color: ColorConstant.indigo300,
                                            fontSize: 15.0,
                                            fontWeight: FontWeight.normal),
                                        overflow: TextOverflow.clip,
                                        maxLines: 1,
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: height * 0.01,
                          ),
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 3,
                                backgroundColor: Colors.black,
                              ),
                              SizedBox(width: 8),
                              race.status == "end"
                                  ? Text("lbl_distance".tr +
                                      " : " +
                                      formatNumber(race.distance_traveled, 2)
                                          .toString() +
                                      ' km')
                                  : SizedBox(),
                              SizedBox(width: 8),
                              CircleAvatar(
                                radius: 3,
                                backgroundColor: Colors.black,
                              ),
                              SizedBox(width: 8),
                              Text(getMessageDateLabel(race.createdAt)
                                  .toString()),
                            ],
                          ),
                          SizedBox(
                            height: height * 0.01,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(right: 5),
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.topRight,
                            child: CustomImageView(
                              imagePath: ImageConstant.imgBikers1,
                              height: 35,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
