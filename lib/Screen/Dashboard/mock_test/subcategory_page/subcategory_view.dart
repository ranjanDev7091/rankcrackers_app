import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../constants/rs_c.dart';
import '../../../../widget/rs_t_i_b.dart';
import '../../../../widget/styles/rs_style.dart';
import '../../common_page/test_list/test_list_view.dart';
import 'subcategory_controller.dart';

class SubCategoryView {
  static void show({required String title, required String iconPath}) {
    final SubCategoryController controller = Get.find<SubCategoryController>();

    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
        ),

        child: SafeArea(
          top: false,

          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                Container(
                  width: 48,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),

                const SizedBox(height: 14),

                Row(
                  children: [
                    Expanded(
                      child: RSText(
                        "$title Exams",
                        style: TStyle.f18_B.styleWith(
                          fontWeight: FontWeight.w700,
                          color: const Color(0xff1B1B1B),
                        ),
                      ),
                    ),

                    InkWell(
                      onTap: () => Get.back(),

                      borderRadius: BorderRadius.circular(30),

                      child: Container(
                        height: 36,
                        width: 36,

                        decoration: BoxDecoration(
                          color: RSColor.cbtTeal.withOpacity(0.10),
                          shape: BoxShape.circle,
                        ),

                        child: Icon(
                          Icons.close_rounded,
                          color: RSColor.cbtTeal,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                Obx(() {
                  if (controller.isLoading.value) {
                    return const SizedBox(
                      height: 150,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: RSColor.cbtTeal,
                        ),
                      ),
                    );
                  }

                  if (controller.mockTestSubCategory.isEmpty) {
                    return const SizedBox(
                      height: 150,
                      child: Center(child: Text("No Data Found")),
                    );
                  }

                  return ListView.separated(
                    shrinkWrap: true,

                    itemCount: controller.mockTestSubCategory.length,

                    separatorBuilder: (_, __) => const SizedBox(height: 10),

                    itemBuilder: (context, index) {
                      final item = controller.mockTestSubCategory[index];

                      return InkWell(
                        borderRadius: BorderRadius.circular(16),

                        onTap: () {
                          Get.back();

                          Get.to(
                            () => TestListView(
                              parentExam: title,

                              subExam: item.prTitle ?? "",

                              iconPath: iconPath,

                              testType: "Mock Test",

                              testTypeTitle: item.prTitle ?? "",

                              subCategoryId: item.prId ?? 0,
                              prQuestion:'',
                              prDuration: '',
                            ),
                          );
                        },

                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),

                          decoration: BoxDecoration(
                            color: RSColor.cbtNewPrimary.withOpacity(0.1),

                            borderRadius: BorderRadius.circular(16),

                            border: Border.all(
                              color: RSColor.cbtTeal.withOpacity(0.07),
                            ),
                          ),

                          child: Row(
                            children: [
                              Container(
                                height: 42,
                                width: 42,

                                padding: const EdgeInsets.all(8),

                                decoration: BoxDecoration(
                                  color: RSColor.cbtTeal.withOpacity(0.12),

                                  borderRadius: BorderRadius.circular(12),
                                ),

                                child: Image.asset(
                                  iconPath,
                                  fit: BoxFit.contain,
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: RSText(
                                  item.prTitle ?? "",
                                  style: TStyle.f14_B.styleWith(
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xff1B1B1B),
                                  ),
                                ),
                              ),

                              Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 16,
                                color: RSColor.cbtTeal,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }),
              ],
            ),
          ),
        ),
      ),

      isScrollControlled: true,
    );
  }
}
