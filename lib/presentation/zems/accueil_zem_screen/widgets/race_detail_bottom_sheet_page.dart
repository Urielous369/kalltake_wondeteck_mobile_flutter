import 'package:flutter/material.dart';
import 'package:gradient_slide_to_act/gradient_slide_to_act.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/core/utils/responsive_layout.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/controller/accueil_zem_controller.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/widgets/mobile/accept_gradient_slide_to_act_mobile.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/widgets/mobile/pending_gradient_slide_to_act.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/widgets/tablet/accept_gradient_slide_to_act_tablet.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/widgets/tablet/pending_gradient_slide_to_act.dart';
import 'package:zpickup_mobile/presentation/zems/accueil_zem_screen/widgets/zem_send_message_bottom_sheet.dart';
import 'package:zpickup_mobile/presentation/zems/race_map_page/race_map_page.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';
import 'package:zpickup_mobile/presentation/zem_client_chat_page/controller/zem_chat_page_controller.dart';
import 'package:zpickup_mobile/presentation/zem_client_chat_page/zem_chat_page_screen.dart';

class RaceDetailBottomSheetPage extends StatefulWidget {
  final Function(dynamic) onDataSend;

  const RaceDetailBottomSheetPage({Key? key, required this.onDataSend})
      : super(key: key);

  @override
  State<RaceDetailBottomSheetPage> createState() =>
      _RaceDetailBottomSheetPageState();
}

class _RaceDetailBottomSheetPageState extends State<RaceDetailBottomSheetPage> {
  final AccueilZemController controller = Get.put(AccueilZemController());
  final ZemClientChatController chatController =
      Get.put(ZemClientChatController());
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

  @override
  void initState() {
    super.initState();
    _initDiscussion();
  }

  Future<void> _initDiscussion() async {
    if (controller.availableRaceInfos.value != null) {
      await chatController
          .findDiscussionByRaceId(controller.availableRaceInfos.value['_id']);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size.height * 0.5,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: GetBuilder<AccueilZemController>(
        builder: (controller) {
          if (controller.availableRaceInfos.value == null) {
            return Center(child: CircularProgressIndicator());
          }

          return Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context),
                    _buildBody(context),
                  ],
                ),
              ),
              _buildBottomActions(context),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: height * 0.05,
      width: double.infinity,
      decoration: BoxDecoration(
        color: ColorConstant.indigo300,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(12),
          topLeft: Radius.circular(12),
        ),
      ),
      child: Padding(
        padding: ResponsiveLayout.isLandscape(context)
            ? const EdgeInsets.only(left: 2)
            : const EdgeInsets.only(left: 20.0),
        child: Row(
          children: [
            CustomImageView(
              svgPath: ImageConstant.imgArrowleftWhiteA700,
              height: getVerticalSize(25),
              width: getHorizontalSize(25),
              onTap: () => Get.back(),
            ),
            SizedBox(
                width: ResponsiveLayout.isLandscape(context)
                    ? width * 0.1
                    : width * 0.2),
            Text(
              'lbl_race_title'.tr,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
            SizedBox(width: width * 0.03),
            Text(
              'N° ${controller.availableRaceInfos.value['reference'] ?? ''}',
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
            Spacer(),
            Obx(() {
              final discussion = chatController.currentDiscussion.value;
              return discussion.isNotEmpty &&
                      discussion['race']['_id'] ==
                          controller.availableRaceInfos.value['_id']
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: InkWell(
                        onTap: () {
                          Get.to(() => ZemClientChatPage(
                                discussionId: discussion['_id'],
                                discussionTitle: discussion['title'],
                              ));
                        },
                        child: CustomImageView(
                          svgPath: ImageConstant.imgMessage,
                          color: ColorConstant.whiteA700,
                          height: 30,
                        ),
                      ),
                    )
                  : SizedBox();
            })
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5.0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: ListBody(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Obx(() {
                          try {
                            if (controller.availableRaceInfos.value == null) {
                              return Center(
                                child: CircularProgressIndicator(
                                  color: ColorConstant.indigo300,
                                ),
                              );
                            }
                            return Text(
                              "lbl_a".tr +
                                  " " +
                                  ((controller.availableRaceInfos
                                              .value?['service_duration'] ??
                                          0)
                                      .toString()) +
                                  "lbl_pres".tr,
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.bold),
                            );
                          } catch (e) {
                            return Center(
                              child: Text(
                                "Une erreur s'est produite",
                                style: TextStyle(color: Colors.red),
                              ),
                            );
                          }
                        }),
                        CustomImageView(
                          imagePath: ImageConstant.imgBikers1,
                          height: ResponsiveLayout.isLandscape(context)
                              ? getSize(60)
                              : getVerticalSize(45),
                          width: ResponsiveLayout.isLandscape(context)
                              ? getSize(60)
                              : getHorizontalSize(45),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: 15, right: 15, top: 5, bottom: 5),
            child: Row(
              children: [
                controller.availableRaceInfos['user']['user_profile_image'] != null 
                                  ? CircleAvatar(
                                      radius: 25,
                                      backgroundImage: NetworkImage(
                                        '$originUrl${controller.availableRaceInfos['user']['user_profile_image']}'
                                      )
                                    ) 
                                  : CircleAvatar(
                                      radius: 25,
                                      backgroundImage: AssetImage(
                                        ImageConstant.imgUser,
                                      )
                                    ),
                SizedBox(width: 16),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(
                            () => Text(
                              '${controller.availableRaceInfos.value['user']['firstname']} ${controller.availableRaceInfos.value['user']['lastname']}',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 5,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    margin: EdgeInsets.only(top: 6),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "lbl_lieu".tr +
                          " :  ${controller.availableRaceInfos.value['street']} - ${controller.availableRaceInfos.value['locality']} ",
                      style: TextStyle(
                        color: ColorConstant.indigo300,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                children: [
                  Text(
                    "lbl_latitude".tr +
                        " : ${formatNumber(this.controller.availableRaceInfos.value['initial_latitude'], 4)}",
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(
                    width: width * 0.01,
                  ),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                        color: ColorConstant.indigo300,
                        borderRadius: BorderRadius.circular(50)),
                  ),
                  Text(
                    "lbl_longitude".tr +
                        " : ${formatNumber(this.controller.availableRaceInfos.value['initial_longitude'], 4)}",
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              SizedBox(
                height: height * 0.012,
              ),
              Row(
                children: [
                  Text(
                      getMessageDateLabel(this
                          .controller
                          .availableRaceInfos
                          .value['created_at']),
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w400)),
                  SizedBox(
                    width: 5,
                  ),
                  Container(
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(50)),
                  ),
                  SizedBox(
                    width: 8,
                  ),
                  Text(
                      formatNumber(
                              this.controller.availableRaceInfos.value['service_km'],
                              2) +
                          " km",
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w400)),
                ],
              ),
              (controller.availableRaceInfos.value['status'] == "pending")
                  ? Column(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Ce que je gagne avec KallTake",
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.w800),
                            ),
                            SizedBox(
                              height: height * 0.01,
                            ),
                            Text(
                              'Lorem ipsum dolor sit amet, consectetur adipiscing elit, '
                              'sed do eiusmod tempor incididunt ut labore'
                              ' et dolore magna aliqua.',
                              style: TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w400),
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey.withOpacity(0.5),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Comment ça marche ?",
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.w800),
                            ),
                          ],
                        ),
                        Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 35.0, vertical: 5.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Commencer la course",
                                  style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800),
                                ),
                                SizedBox(
                                  height: height * 0.006,
                                ),
                                Text(
                                  "Acceptez d'abord la course, puis, devant le client, faites glisser pour scanner son QR code.",
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400),
                                )
                              ],
                            )),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 35.0, vertical: 5.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Terminer la course",
                                style: TextStyle(
                                    fontSize: 20, fontWeight: FontWeight.w800),
                              ),
                              SizedBox(
                                height: height * 0.006,
                              ),
                              Text(
                                "Arrivé à destination, devant le client, faites glisser pour scanner son QR code.",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400),
                              )
                            ],
                          ),
                        ),
                      ],
                    )
                  : SizedBox(),
              SizedBox(
                height: size.height * 0.2 + 15,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return Positioned(
      bottom: 15,
      child: Container(
        width: size.width,
        height: size.height * 0.2,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Obx(() {
                final status =
                    controller.availableRaceInfos.value?['status'] ?? '';

                if (status == 'pending') {
                  return _buildPendingActions();
                } else if (status == 'accepted') {
                  return _buildAcceptedActions(context);
                } else if (status == 'start') {
                  return _buildStartActions(context);
                } else if (status == 'end') {
                  return _buildEndActions();
                }

                return SizedBox();
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPendingActions() {
    return Obx(
      () => controller.loading.value
          ? Center(
              child: CircularProgressIndicator(
                color: Color(0Xff796CE7),
              ),
            )
          : ResponsiveLayout(
              mobile: PendingGradientSlideToActMobile(
                  controller: controller, widget: widget),
              tablet: PendingGradientSlideToActTablet(
                  controller: controller, widget: widget),
            ),
    );
  }

  Widget _buildAcceptedActions(BuildContext context) {
    return Container(
      color: ColorConstant.whiteA700,
      child: Column(
        children: [
          Obx(() => controller.loading.value
              ? Center(
                  child: CircularProgressIndicator(
                    color: Color(0Xff796CE7),
                  ),
                )
              : ResponsiveLayout(
                  mobile:
                      AcceptGradientSlideToActMobile(controller: controller),
                  tablet:
                      AcceptGradientSlideToActTablet(controller: controller),
                )),
          SizedBox(
            height: 8,
          ),
          Padding(
            padding:
                EdgeInsets.only(bottom: 12.0, left: 10.0, right: 10.0, top: 10),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  controller.raceStatus['status'] == "accepted"
                      ? Obx(() => InkWell(
                            onTap: controller.loading.value
                                ? null
                                : () {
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
                                                        Get.back();
                                                      },
                                                    )
                                                  ],
                                                ))
                                          ],
                                        ),
                                      ),
                                    );
                                    controller.btnController.stop();
                                  },
                            child: Container(
                              width: size.width * 0.4,
                              padding: EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                color: controller.loading.value
                                    ? Colors.grey
                                    : ColorConstant.red400,
                                border: Border.all(color: Colors.grey[300]!),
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
                                    ),
                                  ),
                                  Text('cancel'.tr,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.left,
                                      style: AppStyle.txtPoppinsBold14Red400
                                          .copyWith(
                                              height: getVerticalSize(1.00),
                                              fontSize: 12,
                                              color: Colors.white))
                                ],
                              ),
                            ),
                          ))
                      : SizedBox(),
                  SizedBox(width: 8),
                  Obx(() => GestureDetector(
                        onTap: controller.loading.value
                            ? null
                            : () {
                                makingPhoneCall(controller.raceStatus['user']
                                    ['phone_number']);
                              },
                        child: Container(
                          width: size.width * 0.4,
                          padding: EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: controller.loading.value
                                ? Colors.grey
                                : ColorConstant.indigo300,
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
                                ),
                              ),
                              Text('lbl_btn_appel'.tr,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.left,
                                  style: AppStyle.txtPoppinsBold14Red400
                                      .copyWith(
                                          height: getVerticalSize(1.00),
                                          fontSize: 12,
                                          color: Colors.white))
                            ],
                          ),
                        ),
                      )),
                  SizedBox(width: 8),
                  Obx(() => GestureDetector(
                        onTap: controller.loading.value
                            ? null
                            : () {
                                Get.bottomSheet(
                                  ZemSendMessageBottomSheet(),
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                );
                              },
                        child: Container(
                          width: size.width * 0.4,
                          padding: EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: controller.loading.value
                                ? Colors.grey
                                : ColorConstant.teal500,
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
                                  style: AppStyle.txtPoppinsBold14Red400
                                      .copyWith(
                                          height: getVerticalSize(1.00),
                                          fontSize: 12,
                                          color: Colors.white))
                            ],
                          ),
                        ),
                      )),
                  SizedBox(width: 8),
                  Obx(() => GestureDetector(
                        onTap: controller.loading.value
                            ? null
                            : () async {
                                String phoneNumber = controller
                                    .raceStatus['user']['phone_number'];
                                phoneNumber = phoneNumber.replaceAll(
                                    RegExp(r'[^\d+]'), '');
                                final Uri whatsappUrl =
                                    Uri.parse('https://wa.me/$phoneNumber');

                                if (await canLaunchUrl(whatsappUrl)) {
                                  await launchUrl(whatsappUrl);
                                } else {
                                  Get.snackbar(
                                    'Erreur',
                                    'Impossible d\'ouvrir WhatsApp',
                                    snackPosition: SnackPosition.BOTTOM,
                                  );
                                }
                              },
                        child: Container(
                          width: size.width * 0.4,
                          padding: EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: controller.loading.value
                                ? Colors.grey
                                : Color(0xFF73E577),
                            border: Border.all(color: Colors.grey[300]!),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: CustomImageView(
                                  svgPath: ImageConstant.imgWhatsapp,
                                  color: Colors.white,
                                  height: 14,
                                ),
                              ),
                              Text('lbl_btn_wp'.tr,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.left,
                                  style: AppStyle.txtPoppinsBold14Red400
                                      .copyWith(
                                          height: getVerticalSize(1.00),
                                          fontSize: 12,
                                          color: Colors.white))
                            ],
                          ),
                        ),
                      )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStartActions(BuildContext context) {
    return Obx(() {
      // Vérifier l'état actuel
      final bool isLoading = controller.loading.value;
      final String status = controller.availableRaceInfos.value['status'] ?? '';

      // Si le statut est "start", on utilisera SchedulerBinding pour mettre à jour loading
      if (status == 'start' && isLoading) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          controller.loading.value = false;
        });
      }

      return isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: Color.fromARGB(255, 249, 45, 83),
              ),
            )
          : ResponsiveLayout(
              mobile: _endGradientSlideToActMobile(context),
              tablet: _endGradientSlideToActTablet(context),
            );
    });
  }

  Widget _endGradientSlideToActMobile(BuildContext context) {
    return GradientSlideToAct(
      width: size.width * 0.9,
      text: "lbl_slide_to_end".tr,
      textStyle: TextStyle(color: Colors.white, fontSize: 15),
      backgroundColor: Color.fromARGB(255, 249, 45, 83),
      onSubmit: () async {
        controller.loading.value = true;
        try {
          await bottomSheetConfirmBeforeEndRace(context);
        } catch (e) {
          controller.loading.value = false;
        }
      },
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.fromARGB(255, 249, 45, 83),
          Color(0xffffffff),
        ],
      ),
    );
  }

  Widget _endGradientSlideToActTablet(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          right: ResponsiveLayout.isLandscape(context)
              ? getHorizontalSize(190)
              : getHorizontalSize(65)),
      child: GradientSlideToAct(
        width: size.width * 0.9,
        text: "lbl_slide_to_end".tr,
        textStyle: TextStyle(color: Colors.white, fontSize: 15),
        backgroundColor: Color.fromARGB(255, 249, 45, 83),
        onSubmit: () async {
          controller.loading.value = true;
          try {
            await bottomSheetConfirmBeforeEndRace(context);
          } catch (e) {
            controller.loading.value = false;
          }
        },
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.fromARGB(255, 249, 45, 83),
            Color(0xffffffff),
          ],
        ),
      ),
    );
  }

  Widget _buildEndActions() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.green[100],
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.all(16),
      child: Text(
        'lbl_race_ended_text'.tr +
            " " +
            formatNumber(
                controller.availableRaceInfos.value["distance_traveled"], 3) +
            " km",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.black,
          fontFamily: 'Poppins',
          fontSize: 17,
        ),
      ),
    );
  }

  getMapView() {
    return RaceMapPage(
      race: controller.availableRaceInfos.value,
    );
  }

  bottomSheetConfirmBeforeEndRace(context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      builder: (context) {
        return StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
          return SingleChildScrollView(
            child: Container(
              width: double.infinity,
              decoration: AppDecoration.fillWhiteA700.copyWith(
                borderRadius: BorderRadiusStyle.circleBorder19,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: getPadding(
                      left: 58,
                      top: 29,
                      right: 58,
                    ),
                    child: Text(
                      "lbl_end_race_title".tr,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.left,
                      style: AppStyle.txtMontserratRomanBold18
                          .copyWith(fontSize: 20),
                    ),
                  ),
                  Padding(
                    padding: getPadding(
                      left: 58,
                      top: 16,
                      right: 58,
                    ),
                    child: Text(
                      "lbl_end_race_msg_voulez_vous_vraiment".tr,
                      textAlign: TextAlign.center,
                      style: AppStyle.txtMontserratRomanBold18
                          .copyWith(color: Colors.orange),
                    ),
                  ),
                  Padding(
                    padding: getPadding(
                      left: 58,
                      top: 34,
                      right: 58,
                      bottom: 62,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        CustomButton(
                          height: 54,
                          width: size.width * 0.30,
                          text: "no".tr,
                          margin: getMargin(
                            top: 26,
                            bottom: 5,
                          ),
                          variant: ButtonVariant.OutlineBlueGrey800,
                          fontStyle: ButtonFontStyle.PoppinsBold16White,
                          alignment: Alignment.center,
                          onTap: () {
                            Get.back();
                            Get.back();
                          },
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        CustomButton(
                          height: 54,
                          width: size.width * 0.30,
                          text: "yes".tr,
                          margin: getMargin(
                            top: 26,
                            bottom: 5,
                          ),
                          variant: ButtonVariant.OutlineIndigo300,
                          fontStyle: ButtonFontStyle.PoppinsBold16Indigo300,
                          alignment: Alignment.center,
                          onTap: () {
                            controller.requireCodePinToEnd(
                                controller.availableRaceInfos.value);
                            Get.back();
                          },
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        });
      },
    );
  }
}
