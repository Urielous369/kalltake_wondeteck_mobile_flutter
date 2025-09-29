import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:zpickup_mobile/data/functions/Functions.dart';
import 'package:zpickup_mobile/presentation/share_screen/controller/share_controller.dart';
import 'package:zpickup_mobile/presentation/share_screen/widgets/share_bottom_sheet.dart';

class ReferredPage extends GetWidget<ShareController> {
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
        title: Text(
          'Mes Parrainages',
          style: TextStyle(
              color: ColorConstant.whiteA700,
              fontSize: 20,
              fontWeight: FontWeight.normal),
        ),
        actions: [
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.refresh,
                    size: 20, color: ColorConstant.whiteA700),
                onPressed: () => controller.getReferralsList(),
              ),
              IconButton(
                icon: Icon(Icons.person_add,
                    size: 20, color: ColorConstant.whiteA700),
                onPressed: () async {
                  final bool? copied = await Get.bottomSheet<bool>(
                    ShareBottomSheet(),
                    isScrollControlled: true,
                    isDismissible: true,
                  );

                  if (copied == true) {
                    appSnackBar('Succès', 'Copie effectuée',
                        'Votre code de parrainage a été copié dans votre presse-papiers');
                  }
                },
              ),
            ],
          ),
        ],
      ),
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          color: ColorConstant.indigo30019,
        ),
        child: Obx(() {
          if (controller.loading.value) {
            return Center(
              child: CircularProgressIndicator(
                color: ColorConstant.indigo300,
              ),
            );
          }

          final referrals = controller.referralsList;

          return referrals.isEmpty
              ? Center(
                  child: Text('Aucun filleul pour le moment',
                      style: TextStyle(color: ColorConstant.gray500)),
                )
              : ListView.builder(
                  itemCount: referrals.length,
                  padding: EdgeInsets.all(14),
                  itemBuilder: (context, index) {
                    final referral = referrals[index];
                    final referred = referral['referred'];

                    return Container(
                      margin: EdgeInsets.only(bottom: 10),
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: ColorConstant.whiteA700,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: ColorConstant.black900.withOpacity(0.1),
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: ColorConstant.indigo300,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  getInitials(referred['firstname'],
                                      referred['lastname']),
                                  style: TextStyle(
                                    color: ColorConstant.whiteA700,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${referred['firstname']} ${referred['lastname']}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: ColorConstant.black900,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Inscrit le: ${_formatDate(referred['created_at'])}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: ColorConstant.gray500,
                                  ),
                                ),
                              ],
                            ),
                            if (referred['user_type'] == 'customer') ...[
                              if (referred['user_races_count'] != null) ...[
                                SizedBox(width: 12),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: ColorConstant.indigo300.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    '${referred['user_races_count']}',
                                    style: TextStyle(
                                      color: ColorConstant.indigo300,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ]
                            ],

                            if (referred['user_type'] == 'zem') ...[
                              if (referred['zem_races_count'] != null) ...[
                                SizedBox(width: 12),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: ColorConstant.indigo300.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    '${referred['zem_races_count']}',
                                    style: TextStyle(
                                      color: ColorConstant.indigo300,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ]
                            ],

                            SizedBox(width: 12),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: ColorConstant.indigo300.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '${referral['bonus_amount']} XOF',
                                style: TextStyle(
                                  color: ColorConstant.indigo300,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
        }),
      ),
    );
  }

  String _formatDate(String dateStr) {
    final date = DateTime.parse(dateStr);
    return '${date.day}/${date.month}/${date.year}';
  }
}
