import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/core/utils/responsive_layout.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/controller/accueil_controller.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/widgets/send_message_bottom_sheet.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/controller/accueil_zem_controller.dart';
import 'package:zpickup_mobile/presentation/zems/race_map_page/race_map_page.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/presentation/zem_client_chat_page/controller/zem_chat_page_controller.dart';
import 'package:zpickup_mobile/presentation/zem_client_chat_page/zem_chat_page_screen.dart';

class CustomZemDetailsBottomSheet extends StatefulWidget {
  final dynamic raceStatus;

  CustomZemDetailsBottomSheet({
    Key? key,
    this.raceStatus,
  }) : super(key: key);

  @override
  State<CustomZemDetailsBottomSheet> createState() =>
      _CustomZemDetailsBottomSheetState();
}

class _CustomZemDetailsBottomSheetState
    extends State<CustomZemDetailsBottomSheet> {
  AccueilController controller = Get.put(AccueilController());

  AccueilZemController zemController = Get.put(AccueilZemController());
  ZemClientChatController chatController = Get.put(ZemClientChatController());

  GoogleMapController? mapController;
  Timer? locationTimer;
  List<LatLng> routePoints = [];
  List<LatLng> traveledPoints = []; // Points déjà parcourus
  String currentAddress = '';
  StreamSubscription<Position>? positionStream;
  LatLng? lastZemPosition;

  BitmapDescriptor zemIcon = BitmapDescriptor.defaultMarker;
  BitmapDescriptor customerIcon = BitmapDescriptor.defaultMarker;

  final LocationSettings locationSettings = LocationSettings(
    accuracy: LocationAccuracy.high,
    distanceFilter: 10, // En mètres
  );

  @override
  void initState() {
    super.initState();
    _checkDiscussion();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    setCustomMarkerIcon(context);
  }

  void setCustomMarkerIcon(BuildContext context) {
    final ImageConfiguration imageConfiguration =
        createLocalImageConfiguration(context, size: Size(8, 8));

    BitmapDescriptor.fromAssetImage(
      imageConfiguration,
      'assets/images/zem_icon.png',
    ).then((icon) {
      zemIcon = icon;
    });

    BitmapDescriptor.fromAssetImage(
      imageConfiguration,
      'assets/images/customer_icon.png',
    ).then((icon) {
      customerIcon = icon;
    });
  }

  @override
  void dispose() {
    positionStream?.cancel();
    locationTimer?.cancel();
    super.dispose();
  }

  Future<void> _checkDiscussion() async {
    final discussion = await chatController
        .findDiscussionByRaceId(controller.raceStatus['_id']);
    if (discussion != null) {
      print("Discussion trouvée:");
      print("ID de la discussion: ${discussion['_id']}");
      print("ID de la course: ${discussion['race']['_id']}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        height: ResponsiveLayout.isTablet(context)
            ? Get.height * 0.24
            : Get.height * 0.35,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // En-tête
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back),
                    onPressed: () => Get.back(),
                  ),
                  Text(
                    'msg_text_suivre_trajet'.tr,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  Obx(() {
                    final discussion = chatController.currentDiscussion.value;
                    return discussion.isNotEmpty &&
                            discussion['race']['_id'] ==
                                controller.raceStatus['_id']
                        ? InkWell(
                            onTap: () {
                              Get.to(() => ZemClientChatPage(
                                    discussionId: discussion['_id'],
                                    discussionTitle: discussion['title'],
                                  ));
                            },
                            child: CustomImageView(
                              svgPath: ImageConstant.imgMessage,
                              color: ColorConstant.indigo300,
                              height: 35,
                            ),
                          )
                        : SizedBox();
                  })
                ],
              ),
            ),

            Container(
              margin: EdgeInsets.only(left: 20, right: 20, bottom: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        color: ColorConstant.indigo300,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15),
                        )),
                    padding: EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'lbl_info_conducteur'.tr,
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15),
                        ),
                        badgetStatus(controller.raceStatus['status'])
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        CircleAvatar(
                            radius: 25,
                            backgroundImage: NetworkImage(
                                '$originUrl${controller.zemInfos.value['zem_profile_image']}')),
                        SizedBox(width: 16),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Obx(
                                      () => Text(
                                        controller.zemInfos.value != null &&
                                                controller.zemInfos
                                                        .value['user'] !=
                                                    null
                                            ? '${controller.zemInfos.value['user']['firstname'] ?? ''} ${controller.zemInfos.value['user']['lastname'] ?? ''}'
                                            : 'Chargement...',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Obx(
                                      () => Text(
                                        '${'lbl_text_plaque'.tr}: ${controller.zemInfos.value?['number_plate'] ?? ''}',
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 8),
                              RatingBar(
                                maxRating: 1,
                                minRating: 5,
                                initialRating: 3.5,
                                allowHalfRating: true,
                                onRatingUpdate: (rating) {
                                  print(rating);
                                },
                                ratingWidget: RatingWidget(
                                  full: Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                  ),
                                  half: Icon(
                                    Icons.star_half_outlined,
                                    color: Colors.amber,
                                  ),
                                  empty: Icon(
                                    Icons.star,
                                    color: Colors.grey,
                                  ),
                                ),
                                tapOnlyMode: true,
                                ignoreGestures: true,
                                itemSize: 15,
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsets.only(bottom: 12.0, left: 10.0, right: 10.0),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          controller.raceStatus['status'] == "accepted"
                              ? InkWell(
                                  onTap: () {
                                    Get.back();
                                    showMaterialModalBottomSheet(
                                      context: context,
                                      builder: (context) => Container(
                                        padding: getPadding(
                                          left: 29,
                                          top: 27,
                                          right: 29,
                                          bottom: 27,
                                        ),
                                        decoration:
                                            AppDecoration.fillGray100.copyWith(
                                          borderRadius:
                                              BorderRadiusStyle.roundedBorder10,
                                        ),
                                        height: size.height * 0.32,
                                        child: Column(
                                          children: [
                                            Text('lbl_cancel_race'.tr,
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.left,
                                                style: AppStyle
                                                    .txtPoppinsBold14Red400
                                                    .copyWith(
                                                        height: getVerticalSize(
                                                            1.00),
                                                        fontSize: 18)),
                                            SizedBox(
                                              height: 20,
                                            ),
                                            Text(
                                              'lbl_cancel_race_question'.tr,
                                              overflow: TextOverflow.clip,
                                              textAlign: TextAlign.center,
                                              style: AppStyle
                                                  .txtPoppinsRegular30
                                                  .copyWith(
                                                      height:
                                                          getVerticalSize(2.00),
                                                      fontSize: 14),
                                            ),
                                            SizedBox(
                                              height: 8,
                                            ),
                                            Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceEvenly,
                                                  children: [
                                                    CustomButton(
                                                      height: 54,
                                                      width: size.width * 0.35,
                                                      text: "no".tr,
                                                      margin: getMargin(
                                                        top: 26,
                                                        bottom: 5,
                                                      ),
                                                      variant: ButtonVariant
                                                          .OutlineBlueGrey800,
                                                      fontStyle: ButtonFontStyle
                                                          .PoppinsBold16White,
                                                      alignment:
                                                          Alignment.center,
                                                      onTap: () {
                                                        Navigator.pop(context);
                                                      },
                                                    ),
                                                    CustomButton(
                                                      height: 54,
                                                      width: size.width * 0.35,
                                                      text: "yes".tr,
                                                      margin: getMargin(
                                                        top: 26,
                                                        bottom: 5,
                                                      ),
                                                      variant: ButtonVariant
                                                          .OutlineIndigo300,
                                                      fontStyle: ButtonFontStyle
                                                          .PoppinsBold16Indigo300,
                                                      alignment:
                                                          Alignment.center,
                                                      onTap: () {
                                                        controller.cancelRace();
                                                        controller.btnController
                                                            .stop();
                                                      },
                                                    )
                                                  ],
                                                ))
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    width: size.width * 0.25,
                                    padding: EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      color: ColorConstant.red400,
                                      border:
                                          Border.all(color: Colors.grey[300]!),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Column(
                                      children: [
                                        Padding(
                                            padding: const EdgeInsets.all(4.0),
                                            child: CustomImageView(
                                              svgPath: ImageConstant.imgTrash,
                                              color: Colors.white,
                                              height: 14,
                                            )),
                                        Text('lbl_btn_cancel'.tr,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.left,
                                            style: AppStyle
                                                .txtPoppinsBold14Red400
                                                .copyWith(
                                                    height:
                                                        getVerticalSize(1.00),
                                                    fontSize: 12,
                                                    color: Colors.white))
                                      ],
                                    ),
                                  ),
                                )
                              : SizedBox(),
                          SizedBox(width: 8),
                          Obx(() {
                            final typeAction = controller.typeAction.value;
                            return Row(
                              children: [
                                if (typeAction == "zem_before_started") ...[
                                  _buildPinCodeButton(
                                    action: "zem_before_started",
                                    icon: ImageConstant.imgPinCode,
                                    text: 'lbl_btn_pin'.tr,
                                    color: Color(0xFFFF9800),
                                  ),
                                  SizedBox(width: 8),
                                ],
                                if (typeAction == "started") ...[
                                  Container(),
                                ],
                                if (typeAction == "zem_before_ended") ...[
                                  _buildPinCodeButton(
                                    action: "zem_before_ended",
                                    icon: ImageConstant.imgPinCode,
                                    text: 'lbl_btn_pin'.tr,
                                    color: Color(0xFF4CAF50),
                                  ),
                                  SizedBox(width: 8),
                                ],
                                if (typeAction == "ended") ...[
                                  Container(),
                                ],
                                _buildMessageButton(),
                                SizedBox(width: 8),
                                _buildCallButton(),
                              ],
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildCallButton() {
    return GestureDetector(
      onTap: () {
        makingPhoneCall(controller.zemInfos.value['user']['phone_number']);
      },
      child: Container(
          width: size.width * 0.25,
          padding: EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: ColorConstant.indigo300,
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            children: [
              Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: CustomImageView(
                    svgPath: ImageConstant.imgCall,
                    color: Colors.white,
                    height: 14,
                  )),
              Text('lbl_btn_appel'.tr,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.left,
                  style: AppStyle.txtPoppinsBold14Red400.copyWith(
                      height: getVerticalSize(1.00),
                      fontSize: 12,
                      color: Colors.white))
            ],
          )),
    );
  }

  Widget _buildMessageButton() {
    return GestureDetector(
      onTap: () {
        Get.bottomSheet(
          SendMessageBottomSheet(),
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
        );
      },
      child: Container(
          width: size.width * 0.25,
          padding: EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: ColorConstant.teal500,
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            children: [
              Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: CustomImageView(
                    svgPath: ImageConstant.imgMessage,
                    color: Colors.white,
                    height: 14,
                  )),
              Text('lbl_btn_msg'.tr,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.left,
                  style: AppStyle.txtPoppinsBold14Red400.copyWith(
                      height: getVerticalSize(1.00),
                      fontSize: 12,
                      color: Colors.white))
            ],
          )),
    );
  }

  Widget _buildPinCodeButton({
    required String action,
    required String icon,
    required String text,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        controller.showInputDialog(action);
      },
      child: Container(
        width: size.width * 0.25,
        padding: EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: color,
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: CustomImageView(
                svgPath: icon,
                color: Colors.white,
                height: 14,
              ),
            ),
            Text(text,
                overflow: TextOverflow.ellipsis,
                style: AppStyle.txtPoppinsBold14Red400.copyWith(
                    height: getVerticalSize(1.00),
                    fontSize: 12,
                    color: Colors.white))
          ],
        ),
      ),
    );
  }

  getMapView() {
    // Position position = await determinePosition();
    //  Get.to(() => RaceMapPage(race: controller.availableRaceInfos.value,));

    return RaceMapPage(
      race: controller.raceStatus,
    );
  }
}
