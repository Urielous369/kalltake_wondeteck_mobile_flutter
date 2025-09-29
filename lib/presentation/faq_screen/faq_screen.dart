import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/faq_screen/controller/faq_controller.dart';

class FaqScreen extends GetView<FaqController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorConstant.indigo300,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios,
              size: 20, color: ColorConstant.whiteA700),
          onPressed: () => Get.back(),
        ),
        centerTitle: true,
        title: Text(
          'FAQ',
          style: TextStyle(
              color: ColorConstant.whiteA700,
              fontSize: 20,
              fontWeight: FontWeight.normal),
        ),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: ColorConstant.indigo30019,
        ),
        child: Obx(
          () => controller.loading.value
              ? Center(child: CircularProgressIndicator())
              : controller.allFaqsList.isEmpty
                  ? Center(child: Text("lbl_no_faq".tr))
                  : ListView.builder(
                      itemCount: controller.allFaqsList.length,
                      itemBuilder: (context, index) {
                        final faq = controller.allFaqsList[index];
                        return Card(
                          margin: EdgeInsets.only(bottom: 8),
                          child: ExpansionTile(
                            shape: Border.all(color: ColorConstant.whiteA700),
                            backgroundColor: ColorConstant.whiteA700,
                            title: Text(
                              faq['title'],
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: ColorConstant.black900,
                              ),
                            ),
                            children: [
                              Padding(
                                padding: EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      faq['description'],
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: ColorConstant.gray500,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    if (faq['youtube_video_link'] != null) ...[
                                      YoutubePlayerBuilder(
                                          player: YoutubePlayer(
                                            controller: YoutubePlayerController(
                                              initialVideoId: getYoutubeVideoId(
                                                faq['youtube_video_link'],
                                              ),
                                              flags: YoutubePlayerFlags(
                                                autoPlay: false,
                                                mute: false,
                                              ),
                                            ),
                                            showVideoProgressIndicator: true,
                                            progressIndicatorColor:
                                                ColorConstant.indigo300,
                                          ),
                                          builder: (context, player) {
                                            return player;
                                          })
                                    ],
                                  ],
                                ),
                              )
                            ],
                          ),
                        );
                      },
                    ),
        ),
      ),
    );
  }
}
