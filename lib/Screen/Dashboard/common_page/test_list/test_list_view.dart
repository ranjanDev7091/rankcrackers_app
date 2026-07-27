import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rank_crackers/Screen/Dashboard/common_page/test_list/test_list_controller.dart';
import '../../../../../constants/rs_c.dart';
import '../../../../../widget/rs_t_i_b.dart';
import '../../../../../widget/styles/rs_style.dart';
import '../../../../app_route/app_pages.dart';
import '../common_loader.dart';
import '../test_instructions/test_instructions.dart';



class TestListView extends StatefulWidget {
  final String parentExam;
  final String subExam;
  final String iconPath;
  final String testType;
  final String testTypeTitle;
  final int subCategoryId;
  final String prQuestion;
  final String prDuration;

  const TestListView({
    super.key,
    required this.parentExam,
    required this.subExam,
    required this.iconPath,
    required this.testType,
    required this.testTypeTitle,
    required this.subCategoryId,
    required this.prQuestion,
    required this.prDuration,
  });

  @override
  State<TestListView> createState() => _TestListViewState();
}

class _TestListViewState extends State<TestListView> {
  final TestListController controller =
  Get.put(TestListController());

   bool attempted = false;

    @override
    void initState() {
      super.initState();
      controller.getTestList(
        widget.subCategoryId,

      );
    }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F8F8),
      appBar: AppBar(
        backgroundColor: RSColor.cbtTeal,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: InkWell(
          onTap: () => Get.back(),
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: RSColor.white,
          ),
        ),
        centerTitle: true,
        title: RSText(
          widget.testTypeTitle,
          style: TStyle.f18_B.styleWith(
            fontWeight: FontWeight.w700,
            color: RSColor.white,
          ),
        ),
      ),
      body:Obx(() {

        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(
              color: RSColor.cbtTeal,
            ),

          );
        }

        return Column(
          children: [
            _topInfoCard(),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(14),
                itemCount: controller.testList.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final item = controller.testList[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {

                      // Get.toNamed(
                      //   Routes.INSTRUCTION,
                      //   arguments: item,
                      // );

                      Get.toNamed(
                        Routes.INSTRUCTION,
                        arguments: {
                          "test": item,
                          "parentExam": widget.parentExam,
                          "subExam": widget.subExam,
                        },
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: RSColor.cbtTeal.withOpacity(0.08),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: RSText(
                                  item.prTitle ?? "",
                                  style: TStyle.f16_B.styleWith(
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xff1B1B1B),
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  // color: item["free"]
                                  //     ? Colors.green.withOpacity(0.10)
                                  //     : Colors.orange.withOpacity(0.10),

                                  color: Colors.green.withOpacity(0.10),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: RSText(
                                  // item["free"] ? "Free" : "Premium",
                                  "Free",
                                  style: TStyle.f12_M.styleWith(
                                    // color: item["free"]
                                    //     ? Colors.green
                                    //     : Colors.orange,

                                    color: Colors.green,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              // _metaChip("${item["questions"]} Questions"),
                              //_metaChip("20 Questions"),
                              _metaChip( text:"${item.prQuestion!} Questions"),

                              const SizedBox(width: 8),
                              _metaChip(text:"${item.prDuration} Min"),
                             // _metaChip("60 Min"),
                             //  _metaChip(text: ''),

                              const SizedBox(width: 8),
                              // _metaChip("${item["marks"]} Marks"),

                              _metaChip( text: '20 Marks')
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: attempted
                                    ? Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(
                                    child: RSText(
                                      "Re-attempt",
                                      style: TStyle.f14_B.styleWith(
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xff1B1B1B),
                                      ),
                                    ),
                                  ),
                                )
                                    : Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: RSColor.cbtTeal,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(
                                    child: RSText(
                                      "Start Test",
                                      style: TStyle.f14_B.styleWith(
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }
      )
    );
  }

  Widget _topInfoCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(14, 14, 14, 0),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            RSColor.cbtTeal,
            RSColor.cbtGreenAccent.withOpacity(0.85),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            height: 72,
            width: 72,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Image.asset(
              widget.iconPath,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RSText(
                  widget.parentExam,
                  style: TStyle.f12_M.styleWith(
                    color: Colors.white.withOpacity(0.92),
                  ),
                ),
                const SizedBox(height: 4),
                RSText(
                  widget.subExam,
                  style: TStyle.f16_B.styleWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                RSText(
                  widget.testTypeTitle,
                  style: TStyle.f12_M.styleWith(
                    color: Colors.white.withOpacity(0.95),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _metaChip({required String text}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: RSColor.cbtTeal.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
      ),
      child: RSText(
        text,
        style: TStyle.f12_M.styleWith(color: RSColor.cbtTeal),
      ),
    );
  }
}