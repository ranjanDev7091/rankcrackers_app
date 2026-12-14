// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:rank_crackers/Screen/Dashboard/common_page/test_list/test_list_controller.dart';
// import '../../../../../constants/rs_c.dart';
// import '../../../../../widget/rs_t_i_b.dart';
// import '../../../../../widget/styles/rs_style.dart';
// import '../../../../app_route/app_pages.dart';
// import '../common_loader.dart';
// import '../test_instructions/test_instructions.dart';
//
//
//
// class TestListView extends StatefulWidget {
//   final String parentExam;
//   final String subExam;
//   final String iconPath;
//   final String testType;
//   final String testTypeTitle;
//   final int subCategoryId;
//   final String prQuestion;
//   final String prDuration;
//
//   const TestListView({
//     super.key,
//     required this.parentExam,
//     required this.subExam,
//     required this.iconPath,
//     required this.testType,
//     required this.testTypeTitle,
//     required this.subCategoryId,
//     required this.prQuestion,
//     required this.prDuration,
//   });
//
//   @override
//   State<TestListView> createState() => _TestListViewState();
// }
//
// class _TestListViewState extends State<TestListView> {
//   final TestListController controller =
//   Get.put(TestListController());
//
//    bool attempted = false;
//
//     @override
//     void initState() {
//       super.initState();
//       controller.getTestList(
//         widget.subCategoryId,
//
//       );
//     }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF6F8F8),
//       appBar: AppBar(
//         backgroundColor: RSColor.cbtNewPrimary.withOpacity(0.4),
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         leading: InkWell(
//           onTap: () => Get.back(),
//           child: Icon(
//             Icons.arrow_back_ios_new_rounded,
//             color: RSColor.cbtBlack,
//           ),
//         ),
//         centerTitle: true,
//         title: RSText(
//           widget.testTypeTitle,
//           style: TStyle.f18_B.styleWith(
//             fontWeight: FontWeight.w700,
//             color: RSColor.cbtBlack,
//           ),
//         ),
//       ),
//       body:Obx(() {
//
//         if (controller.isLoading.value) {
//           return const Center(
//             child: CircularProgressIndicator(
//               color: RSColor.cbtNewPrimary,
//             ),
//
//           );
//         }
//
//         return Column(
//           children: [
//             _topInfoCard(),
//             Expanded(
//               child: ListView.separated(
//                 padding: const EdgeInsets.all(14),
//                 itemCount: controller.testList.length,
//                 separatorBuilder: (_, __) => const SizedBox(height: 12),
//                 itemBuilder: (context, index) {
//                   final item = controller.testList[index];
//                   return InkWell(
//                     borderRadius: BorderRadius.circular(20),
//                     onTap: () {
//
//                       // Get.toNamed(
//                       //   Routes.INSTRUCTION,
//                       //   arguments: item,
//                       // );
//
//                       Get.toNamed(
//                         Routes.INSTRUCTION,
//                         arguments: {
//                           "test": item,
//                           "parentExam": widget.parentExam,
//                           "subExam": widget.subExam,
//                         },
//                       );
//                     },
//                     child: Container(
//                       padding: const EdgeInsets.all(14),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(
//                           color: RSColor.cbtTeal.withOpacity(0.08),
//                         ),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: RSText(
//                                   item.prTitle ?? "",
//                                   style: TStyle.f16_B.styleWith(
//                                     fontWeight: FontWeight.w700,
//                                     color: const Color(0xff1B1B1B),
//                                   ),
//                                 ),
//                               ),
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 10,
//                                   vertical: 6,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   // color: item["free"]
//                                   //     ? Colors.green.withOpacity(0.10)
//                                   //     : Colors.orange.withOpacity(0.10),
//
//                                   color: Colors.green.withOpacity(0.10),
//                                   borderRadius: BorderRadius.circular(20),
//                                 ),
//                                 child: RSText(
//                                   // item["free"] ? "Free" : "Premium",
//                                   "Free",
//                                   style: TStyle.f12_M.styleWith(
//                                     // color: item["free"]
//                                     //     ? Colors.green
//                                     //     : Colors.orange,
//
//                                     color: Colors.green,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 10),
//                           Row(
//                             children: [
//                               // _metaChip("${item["questions"]} Questions"),
//                               //_metaChip("20 Questions"),
//                               _metaChip( text:"${item.prQuestion!} Questions"),
//
//                               const SizedBox(width: 8),
//                               _metaChip(text:"${item.prDuration} Min"),
//                              // _metaChip("60 Min"),
//                              //  _metaChip(text: ''),
//
//                               const SizedBox(width: 8),
//                               // _metaChip("${item["marks"]} Marks"),
//
//                               _metaChip( text: '20 Marks')
//                             ],
//                           ),
//                           const SizedBox(height: 12),
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: attempted
//                                     ? Container(
//                                   padding: const EdgeInsets.symmetric(
//                                     vertical: 10,
//                                   ),
//                                   decoration: BoxDecoration(
//                                     color: Colors.grey.shade100,
//                                     borderRadius: BorderRadius.circular(12),
//                                   ),
//                                   child: Center(
//                                     child: RSText(
//                                       "Re-attempt",
//                                       style: TStyle.f14_B.styleWith(
//                                         fontWeight: FontWeight.w600,
//                                         color: const Color(0xff1B1B1B),
//                                       ),
//                                     ),
//                                   ),
//                                 )
//                                     : Container(
//                                   padding: const EdgeInsets.symmetric(
//                                     vertical: 10,
//                                   ),
//                                   decoration: BoxDecoration(
//                                     color: RSColor.cbtNewPrimary.withOpacity(0.8),
//                                     borderRadius: BorderRadius.circular(12),
//                                   ),
//                                   child: Center(
//                                     child: RSText(
//                                       "Start Test",
//                                       style: TStyle.f14_B.styleWith(
//                                         fontWeight: FontWeight.w700,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           )
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         );
//       }
//       )
//     );
//   }
//
//   Widget _topInfoCard() {
//     return Container(
//       width: double.infinity,
//       margin: const EdgeInsets.fromLTRB(14, 14, 14, 0),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             RSColor.cbtNewPrimary.withOpacity(0.5),
//             RSColor.cbtGreenAccent.withOpacity(0.5),
//           ],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         children: [
//           Container(
//             height: 72,
//             width: 72,
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.9),
//               borderRadius: BorderRadius.circular(16),
//             ),
//             child: Image.asset(
//               widget.iconPath,
//               fit: BoxFit.cover,
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 RSText(
//                   widget.parentExam,
//                   style: TStyle.f12_M.styleWith(
//                     color: Colors.black.withOpacity(0.92),
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 RSText(
//                   widget.subExam,
//                   style: TStyle.f16_B.styleWith(
//                     color: Colors.black,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 RSText(
//                   widget.testTypeTitle,
//                   style: TStyle.f12_M.styleWith(
//                     color: Colors.black.withOpacity(0.95),
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _metaChip({required String text}) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: RSColor.cbtTeal.withOpacity(0.08),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: RSText(
//         text,
//         style: TStyle.f12_M.styleWith(color: RSColor.cbtTeal),
//       ),
//     );
//   }
// }
//

import 'dart:math' as math;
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
  final TestListController controller = Get.put(TestListController());

  bool IsAttempted = false;
  bool isShowAll = false;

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
      backgroundColor: const Color(0xffF2FAFA),
      appBar: AppBar(
        backgroundColor: RSColor.cbtNewPrimary.withOpacity(0.4),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: InkWell(
          onTap: () => Get.back(),
          child: Icon(size: 20,
            Icons.arrow_back_ios_new_rounded,
            color: RSColor.cbtBlack,
          ),
        ),
        centerTitle: true,
        title: RSText(
          widget.testTypeTitle,
          style: TStyle.f16_B.styleWith(
            fontWeight: FontWeight.w700,
            color: RSColor.cbtBlack,
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(
              color: RSColor.cbtNewPrimary,
            ),
          );
        }

        int displayCount = isShowAll
            ? controller.testList.length
            : (controller.testList.length > 3 ? 3 : controller.testList.length);

        return Column(
          children: [
            _topInfoCard(),

            // --- NAYA HEADER: "Test Series" aur "See All" Button ---
            _buildTestSeriesHeader(),

            Expanded(
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                itemCount: displayCount,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final item = controller.testList[index];
                  bool isAttempted = false;
                  return InkWell(
                    borderRadius: BorderRadius.circular(16),

                    onTap: () {
                      Get.toNamed(
                        Routes.INSTRUCTION,
                        arguments: {
                          "test": item,
                          "parentExam": widget.parentExam,
                          "subExam": widget.subExam,
                        },
                      );
                    },

                    // onTap: () {
                    //   int questionCount = int.tryParse(item.prQuestion.toString()) ?? 0;
                    //
                    //   if (questionCount <= 0) {
                    //     Get.snackbar(
                    //       "Coming Soon 🚫",
                    //       "This test doesn't have any questions yet. Please check back later.",
                    //       snackPosition: SnackPosition.BOTTOM,
                    //       backgroundColor: Colors.red.shade700,
                    //       colorText: Colors.white,
                    //       margin: const EdgeInsets.all(14),
                    //       borderRadius: 14,
                    //       duration: const Duration(seconds: 3),
                    //     );
                    //     return;
                    //   }
                    //
                    //   Get.toNamed(
                    //     Routes.INSTRUCTION,
                    //     arguments: {
                    //       "test": item,
                    //       "parentExam": widget.parentExam,
                    //       "subExam": widget.subExam,
                    //     },
                    //   );
                    // },

                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // 1. LEFT COLOR STRIP (Image jaisa)
                              Container(
                                width: 6,
                                color: RSColor.cbtNewPrimary,
                              ),

                              // 2. DOTTED CIRCLE WITH DYNAMIC INDEX
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 14),
                                child: Center(
                                  child: CustomPaint(
                                    painter: DottedCirclePainter(
                                      color: RSColor.cbtNewPrimary.withOpacity(0.6),
                                    ),
                                    child: SizedBox(
                                      height: 60,
                                      width: 60,
                                      child: Center(
                                        child: RSText(
                                          (index + 1).toString().padLeft(2, '0'),
                                          style: TStyle.f20_B.styleWith(
                                            color: const Color(0xff0D5D50), // Dark Teal Color
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              // 3. MAIN CONTENT
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(0, 14, 14, 14),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // Title & Free Tag Row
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
                                              color: Colors.green.withOpacity(0.10),
                                              borderRadius: BorderRadius.circular(20),
                                            ),
                                            child: RSText(
                                              "Free",
                                              style: TStyle.f12_M.styleWith(
                                                color: Colors.green,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),


                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 8,
                                        children: [
                                          _metaChip( text:"${item.prQuestion!} Questions"),
                                          _metaChip(text:"${item.prDuration} Min"),
                                          _metaChip( text: '60 Marks')
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      // Row(
                                      //   children: [
                                      //     Expanded(
                                      //       child: IsAttempted
                                      //           ? Container(
                                      //         padding: const EdgeInsets.symmetric(
                                      //           vertical: 10,
                                      //         ),
                                      //         decoration: BoxDecoration(
                                      //           color: Colors.grey.shade100,
                                      //           borderRadius: BorderRadius.circular(12),
                                      //         ),
                                      //         child: Center(
                                      //           child: RSText(
                                      //             "Re-attempt",
                                      //             style: TStyle.f14_B.styleWith(
                                      //               fontWeight: FontWeight.w600,
                                      //               color: const Color(0xff1B1B1B),
                                      //             ),
                                      //           ),
                                      //         ),
                                      //       )
                                      //           : Container(
                                      //         padding: EdgeInsets.symmetric(
                                      //           vertical: 10,
                                      //         ),
                                      //         decoration: BoxDecoration(
                                      //           color: RSColor.cbtNewPrimary.withOpacity(0.8),
                                      //           borderRadius: BorderRadius.circular(12),
                                      //         ),
                                      //         child: Center(
                                      //           child: RSText(
                                      //             "Start Test",
                                      //             style: TStyle.f14_B.styleWith(
                                      //               fontWeight: FontWeight.w700,
                                      //               color: Colors.white,
                                      //             ),
                                      //           ),
                                      //         ),
                                      //       ),
                                      //     ),
                                      //   ],
                                      // )
                                      // --------------------------------------------------------

                                      // --- BUTTON ROW START ---
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          isAttempted
                                              ? Container(
                                            // Vertical aur Horizontal padding adjust ki hai
                                            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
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

                                            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
                                            decoration: BoxDecoration(
                                              color: RSColor.cbtNewPrimary.withOpacity(0.8),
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
                                        ],
                                      )

                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }

  // --- NAYA HEADER WIDGET (Image Jaisa) ---
  Widget _buildTestSeriesHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.assignment_outlined, color: RSColor.cbtNewPrimary, size: 24),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RSText(
                "Test Series",
                style: TStyle.f18_B.styleWith(
                  color: const Color(0xff0D5D50),
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              // Row(
              //   children: [
              //     Container(width: 8, height: 2, color: RSColor.cbtNewPrimary),
              //     const SizedBox(width: 3),
              //     Container(width: 8, height: 2, color: RSColor.cbtNewPrimary),
              //     const SizedBox(width: 3),
              //     Container(width: 8, height: 2, color: RSColor.cbtNewPrimary),
              //   ],
              // )
            ],
          ),
          const Spacer(),

          InkWell(
            onTap: () {
              setState(() {
                isShowAll = !isShowAll; // Toggle See All logic
              });
            },
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: RSColor.cbtNewPrimary.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  RSText(
                    isShowAll ? "Show Less" : "All Tests",
                    style: TStyle.f12_B.styleWith(color: const Color(0xff0D5D50)),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    isShowAll ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                    size: 16,
                    color: const Color(0xff0D5D50),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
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
            RSColor.cbtNewPrimary.withOpacity(0.5),
            RSColor.cbtGreenAccent.withOpacity(0.5),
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
                    color: Colors.black.withOpacity(0.92),
                  ),
                ),
                const SizedBox(height: 4),
                RSText(
                  widget.subExam,
                  style: TStyle.f16_B.styleWith(
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                RSText(
                  widget.testTypeTitle,
                  style: TStyle.f12_M.styleWith(
                    color: Colors.black.withOpacity(0.95),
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

  // AAPKA UNTOUCHED META CHIP DESIGN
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

// --- CUSTOM PAINTER: FOR DOTTED CIRCLE EFFECT AROUND INDEX ---
class DottedCirclePainter extends CustomPainter {
  final Color color;

  DottedCirclePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final radius = size.width / 2;
    final center = Offset(radius, radius);

    final double dashWidth = 4;
    final double dashSpace = 4;
    final double circumference = 2 * math.pi * radius;
    final int dashCount = (circumference / (dashWidth + dashSpace)).floor();

    for (int i = 0; i < dashCount; i++) {
      final double startAngle = (i * (dashWidth + dashSpace)) / radius;
      final double sweepAngle = dashWidth / radius;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}