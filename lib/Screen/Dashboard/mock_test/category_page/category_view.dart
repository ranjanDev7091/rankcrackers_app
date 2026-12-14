import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:rank_crackers/Screen/Dashboard/home_page/Controller.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../constants/rs_c.dart';
import '../../../../widget/rs_t_i_b.dart';
import '../../../../widget/styles/rs_style.dart';
import '../../common_page/common_loader.dart';
import '../subcategory_page/subcategory_controller.dart';
import '../subcategory_page/subcategory_view.dart';
import 'category_controller.dart';

class CategoryView extends StatefulWidget {
  const CategoryView({super.key});

  @override
  State<CategoryView> createState() => _CategoryViewState();
}

class _CategoryViewState extends State<CategoryView> {
  final CategoryController controller = Get.put(CategoryController());

  final SubCategoryController bottomSheetController = Get.put(
    SubCategoryController(),
  );

  int _currentTestBannerIndex = 0;

  final List<Map<String, String>> testBannerItems = [
    {
      "image": "assets/Images/Advertisement1.png",
      "title": "SSC Test Series",
      "subtitle": "Practice chapter-wise and full length mock tests",
    },
    {
      "image": "assets/Images/Advertisement2.png",
      "title": "UPSC Preparation",
      "subtitle": "Daily practice with smart analysis and ranking",
    },
    {
      "image": "assets/Images/Advertisement3.png",
      "title": "Banking Mock Test",
      "subtitle": "Improve speed, accuracy and selection chances",
    },
  ];

  final List<Map<String, String>> examItems = [
    {
      "image": "assets/Icons/upsc.png",
      "title": "UPSC",
      "subtitle": "IAS, PCS, Civil Services",
    },
    {
      "image": "assets/Icons/ssc.png",
      "title": "SSC",
      "subtitle": "CGL, CHSL, GD, MTS",
    },
    {
      "image": "assets/Icons/bank.png",
      "title": "Banking",
      "subtitle": "IBPS, SBI, RBI Exams",
    },
    {
      "image": "assets/Icons/railway.png",
      "title": "Railway",
      "subtitle": "RRB NTPC, Group D",
    },
    {
      "image": "assets/Icons/bihar_police.png",
      "title": "Bihar Police",
      "subtitle": "Constable, SI Practice",
    },
    {
      "image": "assets/Icons/state_exams.png",
      "title": "State Exams",
      "subtitle": "BPSC, UPPSC and more",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final Appbarcontroller = Get.find<Dashboard_Controller>();
    final width = MediaQuery
        .of(context)
        .size
        .width;
    final bool isWeb = width >= 900;
    return Scaffold(
      backgroundColor: const Color(0xffF6F8F8),
      appBar: appBar(Appbarcontroller),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isWeb ? 40 : 8),
              child: CarouselSlider.builder(
                itemCount: testBannerItems.length,
                itemBuilder: (context, index, realIndex) {
                  return _adsBanner(
                    image: testBannerItems[index]["image"]!,
                    //title: testBannerItems[index]["title"]!,
                    // subtitle: testBannerItems[index]["subtitle"]!,
                  );
                },
                options: CarouselOptions(
                  height: isWeb ? 275 : 175,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: isWeb ? 0.78 : 0.95,
                  onPageChanged: (index, reason) {
                    setState(() {
                      _currentTestBannerIndex = index;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 10),
            AnimatedSmoothIndicator(
              activeIndex: _currentTestBannerIndex,
              count: testBannerItems.length,
              effect: WormEffect(
                dotHeight: 8,
                dotWidth: 8,
                spacing: 6,
                dotColor: Colors.grey.shade400,
                activeDotColor: RSColor.cbtTeal,
              ),
            ),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Expanded(
                    child: RSText(
                      "Choose Your Exam",
                      style: TStyle.f18_B.styleWith(
                        fontWeight: FontWeight.w700,
                        color: const Color(0xff1B1B1B),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            Obx(() {
              if (controller.isLoading.value) {
                return const Padding(
                  padding: EdgeInsets.only(top: 100),
                  child: Center(
                    child: CircularProgressIndicator(color: RSColor.cbtTeal),
                  ),
                );
              }
              if (controller.mockTestCategory.isEmpty) {
                return const Center(
                  child: Text("data not found"),
                );
              }

              return isWeb
                  ? GridView.builder(
                shrinkWrap: true,
                clipBehavior: Clip.none,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 40),
                itemCount: controller.mockTestCategory.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 4.6,
                ),
                itemBuilder: (context, index) {
                  final item = controller.mockTestCategory[index];

                  return _examCard(
                    imagePath: "assets/Icons/upsc.png",
                    title: item.prTitle ?? "",
                    subtitle: "Mock Test Practice",
                    isWeb: true,
                    onTap: () async {
                      CommonLoader.show();

                      await bottomSheetController.getSubCategory(
                        item.prId ?? 0,
                      );

                      CommonLoader.hide();

                      // _showExamCategorySheet(
                      //   title: item.prTitle ?? "",
                      //   iconPath: "assets/Icons/upsc.png",
                      // );

                      SubCategoryView.show(
                        title: item.prTitle ?? "",
                        iconPath: "assets/Icons/upsc.png",
                      );
                    },
                  );
                },
              )
                  : ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                itemCount: controller.mockTestCategory.length,
                itemBuilder: (context, index) {
                  final item = controller.mockTestCategory[index];

                  return _examCard(
                    imagePath: "assets/Icons/upsc.png",
                    title: item.prTitle ?? "",
                    subtitle: "Mock Test Practice",
                    isWeb: false,
                    onTap: () async {
                      CommonLoader.show();

                      await bottomSheetController.getSubCategory(
                        item.prId ?? 0,
                      );

                      CommonLoader.hide();

                      // _showExamCategorySheet(
                      //   title: item.prTitle ?? "",
                      //   iconPath: "assets/Icons/upsc.png",
                      // );

                      SubCategoryView.show(
                        title: item.prTitle ?? "",
                        iconPath: "assets/Icons/upsc.png",
                      );
                    },
                  );
                },
              );
            }),

            const SizedBox(height: 14),
          ],
        ),
      ),
    );
  }

  PreferredSize appBar(Dashboard_Controller Appbarcontroller) {
    return PreferredSize(
        preferredSize: Size(Get.width, 50),
        child: Obx(() =>
        Appbarcontroller.isAppbar.value ? SizedBox() : AppBar(
          backgroundColor: RSColor.cbtNewPrimary.withOpacity(0.4),
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: () => Get.back(),
              child: const Icon(
                  Icons.arrow_back_ios_new_outlined, color: Colors.black, size: 20),
            ),
          centerTitle: true,
          title: RSText(
            "Mock Test",
            style: TStyle.f16_B.styleWith(
              color: Colors.black,
              fontWeight: FontWeight.w700,
            ),
          ),
        ))
    );
  }

  // void _showExamCategorySheet({
  //   required String title,
  //   required List<String> exams,
  //   required String iconPath,
  //   required int subCategoryId,
  // })

  // void _showExamCategorySheet({
  //   required String title,
  //   required String iconPath,
  // }) {
  //   Get.bottomSheet(
  //     Container(
  //       decoration: const BoxDecoration(
  //         color: Colors.white,
  //         borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
  //       ),
  //       child: SafeArea(
  //         top: false,
  //         child: Padding(
  //           padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               Container(
  //                 width: 48,
  //                 height: 5,
  //                 decoration: BoxDecoration(
  //                   color: Colors.grey.shade300,
  //                   borderRadius: BorderRadius.circular(30),
  //                 ),
  //               ),
  //               const SizedBox(height: 14),
  //               Row(
  //                 children: [
  //                   Expanded(
  //                     child: RSText(
  //                       "$title Exams",
  //                       style: TStyle.f18_B.styleWith(
  //                         fontWeight: FontWeight.w700,
  //                         color: const Color(0xff1B1B1B),
  //                       ),
  //                     ),
  //                   ),
  //                   InkWell(
  //                     onTap: () => Get.back(),
  //                     borderRadius: BorderRadius.circular(30),
  //                     child: Container(
  //                       height: 36,
  //                       width: 36,
  //                       decoration: BoxDecoration(
  //                         color: RSColor.cbtTeal.withOpacity(0.10),
  //                         shape: BoxShape.circle,
  //                       ),
  //                       child: Icon(
  //                         Icons.close_rounded,
  //                         color: RSColor.cbtTeal,
  //                         size: 20,
  //                       ),
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //               const SizedBox(height: 16),
  //             Obx(() {
  //
  //               if (bottomSheetController.isLoading.value) {
  //                 return const SizedBox(
  //                   height: 150,
  //                   child: Center(
  //                     child: CircularProgressIndicator(
  //                       color: RSColor.cbtTeal,
  //                     ),
  //                   ),
  //                 );
  //               }
  //
  //               if (bottomSheetController.mockTestSubCategory.isEmpty) {
  //                 return const SizedBox(
  //                   height: 150,
  //                   child: Center(
  //                     child: Text("No Data Found"),
  //                   ),
  //                 );
  //               }
  //               return ListView.separated(
  //                 shrinkWrap: true,
  //
  //                 itemCount: bottomSheetController.mockTestSubCategory
  //                     .length,
  //                 separatorBuilder: (_, __) => const SizedBox(height: 10),
  //                 itemBuilder: (context, index) {
  //                   final item =
  //                   bottomSheetController.mockTestSubCategory[index];
  //                   return InkWell(
  //                     borderRadius: BorderRadius.circular(16),
  //
  //                     onTap: () {
  //                       Get.back();
  //
  //                       Get.to(
  //                             () =>
  //                             TestListView(
  //                               parentExam: title,
  //                               subExam: item.prTitle ?? "",
  //                               iconPath: iconPath,
  //                               testType: "Mock Test",
  //                               testTypeTitle: item.prTitle ?? "",
  //                               subCategoryId: item.prId ?? 0,
  //                             ),
  //                       );
  //                     },
  //
  //                     child: Container(
  //                       padding: const EdgeInsets.symmetric(
  //                         horizontal: 14,
  //                         vertical: 14,
  //                       ),
  //                       decoration: BoxDecoration(
  //                         color: const Color(0xffF8FAFB),
  //                         borderRadius: BorderRadius.circular(16),
  //                         border: Border.all(
  //                           color: RSColor.cbtTeal.withOpacity(0.08),
  //                         ),
  //                       ),
  //                       child: Row(
  //                         children: [
  //                           Container(
  //                             height: 42,
  //                             width: 42,
  //                             padding: const EdgeInsets.all(8),
  //                             decoration: BoxDecoration(
  //                               color: RSColor.cbtTeal.withOpacity(0.12),
  //                               borderRadius: BorderRadius.circular(12),
  //                             ),
  //                             child: Image.asset(
  //                               iconPath,
  //                               fit: BoxFit.contain,
  //                             ),
  //                           ),
  //                           const SizedBox(width: 12),
  //                           Expanded(
  //                             child: RSText(
  //                               item.prTitle ?? "",
  //                               style: TStyle.f14_B.styleWith(
  //                                 fontWeight: FontWeight.w600,
  //                                 color: const Color(0xff1B1B1B),
  //                               ),
  //                             ),
  //                           ),
  //                           Icon(
  //                             Icons.arrow_forward_ios_rounded,
  //                             size: 16,
  //                             color: RSColor.cbtTeal,
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   );
  //                 },
  //               );
  //             }
  //             ),
  //             ],
  //           ),
  //         ),
  //       ),
  //     ),
  //     isScrollControlled: true,
  //   );
  // }

  Widget _examCard({
    required String imagePath,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
    required bool isWeb,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: RSColor.cbtNewPrimarySoft.withOpacity(0.2),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: RSColor.cbtTeal.withOpacity(0.08)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 58,
              width: 58,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: RSColor.cbtTeal.withOpacity(0.10),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Image.asset(imagePath, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  RSText(
                    title,
                    style: TStyle.f16_B.styleWith(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xff1B1B1B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  RSText(
                    subtitle,
                    maxLine: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TStyle.f12_M.styleWith(
                      color: Colors.black.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              height: 36,
              width: 36,
              decoration: BoxDecoration(
                color: RSColor.cbtTeal.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: RSColor.cbtTeal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _adsBanner({
    required String image,
    String? title,
    String? subtitle,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          fit: StackFit.expand,
          children: [
// 1. Base Image
            Image.asset(
              image,
              fit: BoxFit.fill,
            ),

            if (title != null || subtitle != null)
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.65),
                      Colors.transparent
                    ],
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                  ),
                ),
              ),

            if (title != null || subtitle != null)
              Positioned(
                left: 16,
                bottom: 16,
                right: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (title != null)
                      RSText(
                        title,
                        style: TStyle.f18_B.styleWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 4),
                      RSText(
                        subtitle,
                        style: TStyle.f12_M.styleWith(
                          color: Colors.white.withOpacity(0.95),

                        ),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

//   Widget _adsBanner({required String image, String? title, String? subtitle}) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.15),
//             blurRadius: 12,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(18),
//         child: Stack(
//           children: [
//             Positioned.fill(child: Image.asset(image, fit: BoxFit.cover)),
//             Positioned.fill(
//               child: Container(
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [Colors.black.withOpacity(0.4), Colors.transparent],
//                     begin: Alignment.bottomLeft,
//                     end: Alignment.topRight,
//                   ),
//                 ),
//               ),
//             ),
//             if (title != null)
//               Positioned(
//                 left: 16,
//                 bottom: 16,
//                 right: 16,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     RSText(
//                       title,
//                       style: TStyle.f18_B.styleWith(
//                         color: Colors.white,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                     if (subtitle != null) ...[
//                       const SizedBox(height: 4),
//                       RSText(
//                         subtitle,
//                         style: TStyle.f12_M.styleWith(
//                           color: Colors.white.withOpacity(0.9),
//                         ),
//                       ),
//                     ],
//                   ],
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class SelectedExamView extends StatelessWidget {
//   final String parentExam;
//   final String subExam;
//   final String iconPath;
//
//   SelectedExamView({
//     super.key,
//     required this.parentExam,
//     required this.subExam,
//     required this.iconPath,
//   });
//
//   List<TestTypeModel> get testTypes => [
//     TestTypeModel(
//       title: "Mock Test",
//       subtitle: "Real exam pattern full length test",
//       type: "mock",
//       totalTests: 24,
//       totalQuestions: 100,
//     ),
//     TestTypeModel(
//       title: "Practice Test",
//       subtitle: "Chapter wise easy to medium level practice",
//       type: "practice",
//       totalTests: 48,
//       totalQuestions: 25,
//     ),
//     TestTypeModel(
//       title: "Previous Year Papers",
//       subtitle: "Previous year solved papers",
//       type: "pyq",
//       totalTests: 16,
//       totalQuestions: 100,
//     ),
//     TestTypeModel(
//       title: "Syllabus",
//       subtitle: "Latest syllabus and exam pattern",
//       type: "syllabus",
//       totalTests: 1,
//       totalQuestions: 0,
//     ),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isWeb = MediaQuery.of(context).size.width > 900;
//
//     return Scaffold(
//       backgroundColor: const Color(0xffF6F8F8),
//       appBar: AppBar(
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         backgroundColor: RSColor.cbtTeal,
//         leading: InkWell(
//           onTap: () => Get.back(),
//           child: Icon(
//             Icons.arrow_back_ios_new_rounded,
//             color: RSColor.white,
//           ),
//         ),
//         centerTitle: true,
//         title: RSText(
//           "Practice Hub",
//           style: TStyle.f18_B.styleWith(
//             fontWeight: FontWeight.w700,
//             color: RSColor.white,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.fromLTRB(
//           isWeb ? 40 : 14,
//           14,
//           isWeb ? 40 : 14,
//           20,
//         ),
//         child: Column(
//           children: [
//             _headerCard(
//               parentExam: parentExam,
//               subExam: subExam,
//               iconPath: iconPath,
//             ),
//             const SizedBox(height: 18),
//             _statsRow(),
//             const SizedBox(height: 18),
//
//             isWeb
//                 ? GridView.builder(
//               shrinkWrap: true,
//               clipBehavior: Clip.none,
//               physics: const NeverScrollableScrollPhysics(),
//               itemCount: testTypes.length,
//               gridDelegate:
//               const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 16,
//                 mainAxisSpacing: 16,
//                 childAspectRatio: 3.8,
//               ),
//               itemBuilder: (context, index) {
//                 final item = testTypes[index];
//                 return _optionCard(
//                   title: item.title,
//                   subtitle: item.subtitle,
//                   icon: _iconByType(item.type),
//                   totalTests: item.totalTests,
//                   onTap: () => _handleTestTypeTap(item),
//                 );
//               },
//             )
//                 : ListView.separated(
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               itemCount: testTypes.length,
//               separatorBuilder: (_, __) => const SizedBox(height: 12),
//               itemBuilder: (context, index) {
//                 final item = testTypes[index];
//                 return _optionCard(
//                   title: item.title,
//                   subtitle: item.subtitle,
//                   icon: _iconByType(item.type),
//                   totalTests: item.totalTests,
//                   onTap: () => _handleTestTypeTap(item),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   void _handleTestTypeTap(TestTypeModel item) {
//     if (item.type == "syllabus") {
//       Get.snackbar(
//         "Syllabus",
//         "$subExam //syllabusopen here",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: RSColor.cbtTeal,
//         colorText: Colors.white,
//         margin: const EdgeInsets.all(12),
//         borderRadius: 12,
//       );
//       return;
//     }
//
//     Get.to(
//           () => TestListView(
//         parentExam: parentExam,
//         subExam: subExam,
//         iconPath: iconPath,
//         testType: item.type,
//         testTypeTitle: item.title,
//       ),
//       transition: Transition.rightToLeft,
//       duration: const Duration(milliseconds: 300),
//     );
//   }
//
//   IconData _iconByType(String type) {
//     switch (type) {
//       case "mock":
//         return Icons.assignment_rounded;
//       case "practice":
//         return Icons.menu_book_rounded;
//       case "pyq":
//         return Icons.history_edu_rounded;
//       case "syllabus":
//         return Icons.list_alt_rounded;
//       default:
//         return Icons.quiz_rounded;
//     }
//   }
//
//   Widget _headerCard({
//     required String parentExam,
//     required String subExam,
//     required String iconPath,
//   }) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             RSColor.cbtTeal,
//             RSColor.cbtGreenAccent.withOpacity(0.85),
//           ],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(24),
//         boxShadow: [
//           BoxShadow(
//             color: RSColor.cbtTeal.withOpacity(0.22),
//             blurRadius: 18,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Container(
//             height: 72,
//             width: 72,
//             padding: const EdgeInsets.only(bottom: 8, left: 6, right: 6),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.9),
//               borderRadius: BorderRadius.circular(18),
//             ),
//             child: iconPath.isNotEmpty
//                 ? Image.asset(iconPath, fit: BoxFit.contain)
//                 : Image.asset("assets/Images/logo2.png", fit: BoxFit.contain),
//           ),
//           const SizedBox(width: 14),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 RSText(
//                   parentExam.isEmpty ? "Exam Category" : parentExam,
//                   style: TStyle.f12_M.styleWith(
//                     color: Colors.white.withOpacity(0.90),
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 RSText(
//                   subExam.isEmpty ? "Selected Exam" : subExam,
//                   maxLine: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: TStyle.f18_B.styleWith(
//                     color: Colors.white,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 RSText(
//                   "Choose your test type and start preparation",
//                   maxLine: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: TStyle.f12_M.styleWith(
//                     color: Colors.white.withOpacity(0.92),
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
//   Widget _statsRow() {
//     return Row(
//       children: [
//         Expanded(
//           child: _smallStatCard(
//             title: "24",
//             subtitle: "Tests",
//             icon: Icons.quiz_rounded,
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: _smallStatCard(
//             title: "78%",
//             subtitle: "Best Score",
//             icon: Icons.star_rounded,
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: _smallStatCard(
//             title: "120+",
//             subtitle: "Questions",
//             icon: Icons.fact_check_rounded,
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _smallStatCard({
//     required String title,
//     required String subtitle,
//     required IconData icon,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: RSColor.cbtTeal.withOpacity(0.08)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.03),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Icon(icon, color: RSColor.cbtTeal, size: 22),
//           const SizedBox(height: 8),
//           RSText(
//             title,
//             style: TStyle.f16_B.styleWith(
//               fontWeight: FontWeight.w700,
//               color: const Color(0xff1B1B1B),
//             ),
//           ),
//           const SizedBox(height: 2),
//           RSText(
//             subtitle,
//             style: TStyle.f12_M.styleWith(
//               color: Colors.black.withOpacity(0.60),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _optionCard({
//     required String title,
//     required String subtitle,
//     required IconData icon,
//     required int totalTests,
//     required VoidCallback onTap,
//   }) {
//     final bool isWeb = Get.width > 900;
//
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(20),
//       child: Container(
//         width: double.infinity,
//         constraints: BoxConstraints(
//           minHeight: isWeb ? 118 : 0,
//         ),
//         padding: const EdgeInsets.all(15),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(color: RSColor.cbtTeal.withOpacity(0.08)),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.04),
//               blurRadius: 12,
//               offset: const Offset(0, 5),
//             ),
//           ],
//         ),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Container(
//               height: 54,
//               width: 54,
//               decoration: BoxDecoration(
//                 color: RSColor.cbtTeal.withOpacity(0.12),
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: Icon(icon, color: RSColor.cbtTeal, size: 26),
//             ),
//             const SizedBox(width: 14),
//             Expanded(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   RSText(
//                     title,
//                     maxLine: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: TStyle.f16_B.styleWith(
//                       fontWeight: FontWeight.w700,
//                       color: const Color(0xff1B1B1B),
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   RSText(
//                     subtitle,
//                     maxLine: 2,
//                     overflow: TextOverflow.ellipsis,
//                     style: TStyle.f12_M.styleWith(
//                       color: Colors.black.withOpacity(0.60),
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   RSText(
//                     "$totalTests tests available",
//                     style: TStyle.f12_M.styleWith(color: RSColor.cbtTeal),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(width: 8),
//             Container(
//               height: 36,
//               width: 36,
//               decoration: BoxDecoration(
//                 color: RSColor.cbtTeal.withOpacity(0.10),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.arrow_forward_ios_rounded,
//                 size: 16,
//                 color: RSColor.cbtTeal,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

}