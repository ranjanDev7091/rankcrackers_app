// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../constants/rs_c.dart';
// import '../../../widget/rs_t_i_b.dart';
// import '../../../widget/styles/rs_style.dart';
//
// class UpcomingExamView extends StatelessWidget {
//   const UpcomingExamView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isWeb =
//         MediaQuery.of(context).size.width > 900;
//     final List<Map<String, String>> exams = [
//       {
//         "title": "SSC CGL 2026",
//         "subtitle": "Combined Graduate Level examination for central posts",
//         "body": "Staff Selection Commission",
//         "stage": "Tier 1",
//         "date": "Expected: March 2026",
//         "mode": "Online CBT",
//         "eligibility": "Graduate Pass",
//         "status": "Upcoming",
//       },
//       {
//         "title": "UPSC Civil Services 2026",
//         "subtitle": "Preliminary examination for IAS, IPS and allied services",
//         "body": "Union Public Service Commission",
//         "stage": "Prelims",
//         "date": "Expected: June 2026",
//         "mode": "Offline / OMR",
//         "eligibility": "Graduate Pass",
//         "status": "Important",
//       },
//       {
//         "title": "RRB NTPC 2026",
//         "subtitle": "Railway recruitment for graduate and undergraduate posts",
//         "body": "Railway Recruitment Board",
//         "stage": "Notification Soon",
//         "date": "Expected: 2026",
//         "mode": "Online CBT",
//         "eligibility": "12th / Graduate",
//         "status": "Expected",
//       },
//       {
//         "title": "IBPS PO 2026",
//         "subtitle": "Probationary Officer recruitment for public sector banks",
//         "body": "Institute of Banking Personnel Selection",
//         "stage": "Pre Exam",
//         "date": "Likely: October 2026",
//         "mode": "Online",
//         "eligibility": "Graduate Pass",
//         "status": "Upcoming",
//       },
//     ];
//
//     return Scaffold(
//       backgroundColor: const Color(0xffF4F7F9),
//       appBar: AppBar(
//         backgroundColor: RSColor.cbtTeal,
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         leading: InkWell(
//           onTap: () => Get.back(),
//           child: const Icon(
//             Icons.arrow_back_ios_new_rounded,
//             color: Colors.white,
//           ),
//         ),
//         centerTitle: true,
//         title: RSText(
//           "Upcoming Exams",
//           style: TStyle.f16_B.styleWith(
//             color: Colors.white,
//             fontWeight: FontWeight.w700,
//           ),
//         ),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: EdgeInsets.symmetric(
//               horizontal: isWeb ? 22 : 0,
//             ),
//             child: _buildTopHeader(exams.length),
//           ),
//
//           Expanded(
//             child: SingleChildScrollView(
//               padding: EdgeInsets.fromLTRB(
//                 isWeb ? 30 : 14,
//                 12,
//                 isWeb ? 30 : 14,
//                 18,
//               ),
//               child: Column(
//                 children: [
//                   _buildNoticeBox(),
//                   const SizedBox(height: 14),
//
//                   isWeb
//                       ? GridView.builder(
//                     shrinkWrap: true,
//                     physics:
//                     const NeverScrollableScrollPhysics(),
//                     itemCount: exams.length,
//                     gridDelegate:
//                     const SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 2,
//                       crossAxisSpacing: 18,
//                       mainAxisSpacing: 18,
//                       childAspectRatio: 1.45,
//                     ),
//                     itemBuilder: (context, index) {
//                       return _buildExamCard(
//                         exams[index],
//                         index,
//                       );
//                     },
//                   )
//                       : Column(
//                     children: List.generate(
//                       exams.length,
//                           (index) => Padding(
//                         padding:
//                         const EdgeInsets.only(bottom: 14),
//                         child: _buildExamCard(
//                           exams[index],
//                           index,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           )
//
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTopHeader(int totalExams) {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           color: RSColor.cbtTeal
//         ),
//         child: Column(
//           children: [
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.12),
//                 borderRadius: BorderRadius.circular(18),
//                 border: Border.all(
//                   color: Colors.white.withOpacity(0.12),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   Container(
//                     height: 54,
//                     width: 54,
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.16),
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                     child: const Icon(
//                       Icons.event_note_rounded,
//                       color: Colors.white,
//                       size: 28,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         RSText(
//                           "Latest Exam Updates",
//                           style: TStyle.f16_B.styleWith(
//                             color: Colors.white,
//                             fontWeight: FontWeight.w700,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         RSText(
//                           "Stay updated with upcoming SSC, UPSC, Railway, Banking and other important exams.",
//                           style: TStyle.f12_M.styleWith(
//                             color: Colors.white.withOpacity(0.90),
//
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 12),
//             Row(
//               children: [
//                 Expanded(
//                   child: _buildMiniInfoCard(
//                     title: "$totalExams",
//                     subtitle: "Exam Alerts",
//                     icon: Icons.assignment_outlined,
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: _buildMiniInfoCard(
//                     title: "Live",
//                     subtitle: "Update Feed",
//                     icon: Icons.notifications_active_outlined,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildMiniInfoCard({
//     required String title,
//     required String subtitle,
//     required IconData icon,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.14),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(
//           color: Colors.white.withOpacity(0.10),
//         ),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: Colors.white, size: 22),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 RSText(
//                   title,
//                   style: TStyle.f16_B.styleWith(
//                     color: Colors.white,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 RSText(
//                   subtitle,
//                   style: TStyle.f10_M.styleWith(
//                     color: Colors.white.withOpacity(0.90),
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
//   Widget _buildNoticeBox() {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: const Color(0xffEEF7FF),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(
//           color: const Color(0xffC9E3FF),
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.03),
//             blurRadius: 8,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Icon(
//             Icons.info_outline_rounded,
//             color: Color(0xff1565C0),
//             size: 22,
//           ),
//           const SizedBox(width: 10),
//           Expanded(
//             child: RSText(
//               "Exam dates shown here are expected schedules. Official notification, admit card and final exam calendar should always be checked once released.",
//               style: TStyle.f12_M.styleWith(
//                 color: const Color(0xff0D3B66),
//
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildExamCard(Map<String, String> item, int index) {
//     return Container(
//       constraints: BoxConstraints(
//         minHeight: Get.width > 900 ? 420 : 0,
//       ),
//
//       decoration: BoxDecoration(
//
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: RSColor.cbtTeal.withOpacity(0.08),
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.045),
//             blurRadius: 14,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
//             decoration: BoxDecoration(
//               color: RSColor.cbtTeal.withOpacity(0.06),
//               borderRadius: const BorderRadius.vertical(
//                 top: Radius.circular(20),
//               ),
//             ),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 52,
//                   width: 52,
//                   decoration: BoxDecoration(
//                     color: RSColor.cbtTeal.withOpacity(0.12),
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                   child: Icon(
//                     index.isEven
//                         ? Icons.menu_book_rounded
//                         : Icons.fact_check_outlined,
//                     color: RSColor.cbtTeal,
//                     size: 27,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       RSText(
//                         item["title"] ?? "",
//                         style: TStyle.f16_B.styleWith(
//                           fontWeight: FontWeight.w700,
//                           color: const Color(0xff101828),
//
//                         ),
//                       ),
//                       const SizedBox(height: 6),
//                       RSText(
//                         item["subtitle"] ?? "",
//                         style: TStyle.f12_M.styleWith(
//                           color: Colors.black.withOpacity(0.65),
//
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 _buildStatusBadge(item["status"] ?? "Upcoming"),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
//             child: Column(
//               children: [
//                 _buildDetailRow(
//                   icon: Icons.account_balance_outlined,
//                   label: "Conducted By",
//                   value: item["body"] ?? "-",
//                 ),
//                 _buildDetailRow(
//                   icon: Icons.layers_outlined,
//                   label: "Stage",
//                   value: item["stage"] ?? "-",
//                 ),
//                 _buildDetailRow(
//                   icon: Icons.calendar_month_outlined,
//                   label: "Exam Date",
//                   value: item["date"] ?? "-",
//                 ),
//                 _buildDetailRow(
//                   icon: Icons.computer_outlined,
//                   label: "Mode",
//                   value: item["mode"] ?? "-",
//                 ),
//                 _buildDetailRow(
//                   icon: Icons.school_outlined,
//                   label: "Eligibility",
//                   value: item["eligibility"] ?? "-",
//                   isLast: true,
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Container(
//                     height: 44,
//                     decoration: BoxDecoration(
//                       color: RSColor.cbtTeal,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Center(
//                       child: RSText(
//                         "View Details",
//                         style: TStyle.f14_B.styleWith(
//                           color: Colors.white,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: Container(
//                     height: 44,
//                     decoration: BoxDecoration(
//                       color: const Color(0xffF4F7FA),
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(
//                         color: const Color(0xffD9E2EC),
//                       ),
//                     ),
//                     child: Center(
//                       child: RSText(
//                         "Get Alert",
//                         style: TStyle.f14_B.styleWith(
//                           color: const Color(0xff344054),
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                     ),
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
//   Widget _buildStatusBadge(String status) {
//     Color bgColor;
//     Color borderColor;
//     Color textColor;
//
//     if (status.toLowerCase() == "important") {
//       bgColor = const Color(0xffFFF4E5);
//       borderColor = const Color(0xffFFD8A8);
//       textColor = const Color(0xffB54708);
//     } else if (status.toLowerCase() == "expected") {
//       bgColor = const Color(0xffEEF4FF);
//       borderColor = const Color(0xffC7D7FE);
//       textColor = const Color(0xff3538CD);
//     } else {
//       bgColor = const Color(0xffECFDF3);
//       borderColor = const Color(0xffABEFC6);
//       textColor = const Color(0xff067647);
//     }
//
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: bgColor,
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(color: borderColor),
//       ),
//       child: RSText(
//         status,
//         style: TStyle.f10_B.styleWith(
//           color: textColor,
//           fontWeight: FontWeight.w700,
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDetailRow({
//     required IconData icon,
//     required String label,
//     required String value,
//     bool isLast = false,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 10),
//       decoration: BoxDecoration(
//         border: isLast
//             ? null
//             : Border(
//           bottom: BorderSide(
//             color: Colors.black.withOpacity(0.05),
//           ),
//         ),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(
//             icon,
//             size: 18,
//             color: RSColor.cbtTeal,
//           ),
//           const SizedBox(width: 10),
//           SizedBox(
//             width: 95,
//             child: RSText(
//               label,
//               style: TStyle.f12_M.styleWith(
//                 color: Colors.black.withOpacity(0.60),
//               ),
//             ),
//           ),
//           Expanded(
//             child: RSText(
//               value,
//               style: TStyle.f12_B.styleWith(
//                 color: const Color(0xff111827),
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../constants/rs_c.dart';
import '../../../widget/rs_t_i_b.dart';
import '../../../widget/styles/rs_style.dart';

class UpcomingExamView extends StatelessWidget {
  const UpcomingExamView({super.key});

  static const Color cbtNewPrimary = Color(0xFF42C597);
  static const Color cbtNewPrimarySoft = Color(0xFFD0FAED);

  @override
  Widget build(BuildContext context) {
    final bool isWeb = MediaQuery.of(context).size.width > 900;

    // Exams List updated with image keys for custom logos
    final List<Map<String, String>> exams = [
      {
        "title": "SSC CGL 2026",
        "subtitle": "Combined Graduate Level",
        "body": "Staff Selection Commission",
        "stage": "Tier 1",
        "date": "Expected: March 2026",
        "mode": "Online CBT",
        "eligibility": "Graduate Pass",
        "status": "UPCOMING",
        "image": "assets/Icons/ssc.png",
      },
      {
        "title": "UPSC Civil Services",
        "subtitle": "Preliminary Exam",
        "body": "Union Public Service Commission",
        "stage": "Prelims",
        "date": "Expected: June 2026",
        "mode": "Offline / OMR",
        "eligibility": "Graduate Pass",
        "status": "IMPORTANT",
        "image": "assets/Icons/upsc.png",
      },
      {
        "title": "RRB NTPC 2026",
        "subtitle": "Non-Technical Popular",
        "body": "Railway Recruitment Board",
        "stage": "Notification Soon",
        "date": "Expected: 2026",
        "mode": "Online CBT",
        "eligibility": "12th / Graduate",
        "status": "EXPECTED",
        "image": "assets/Icons/railway.png",
      },
      {
        "title": "IBPS PO 2026",
        "subtitle": "Probationary Officer",
        "body": "Institute of Banking",
        "stage": "Pre Exam",
        "date": "Likely: October 2026",
        "mode": "Online",
        "eligibility": "Graduate Pass",
        "status": "UPCOMING",
        "image": "assets/Icons/bank.png",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildCurvedHeader(context),

          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                isWeb ? 30 : 16,
                16,
                isWeb ? 30 : 16,
                24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Notice Box (Color matched to new theme)
                  _buildNoticeBox(),
                  const SizedBox(height: 20),

                  // Exam List Grid/List
                  isWeb
                      ? GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: exams.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 18,
                      mainAxisSpacing: 18,
                      childAspectRatio: 1.25,
                    ),
                    itemBuilder: (context, index) {
                      return _buildExamCard(exams[index]);
                    },
                  )
                      : Column(
                    children: List.generate(
                      exams.length,
                          (index) => Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: _buildExamCard(exams[index]),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  

  Widget _buildCurvedHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 10,
        bottom: 24,
      ),
      decoration: BoxDecoration(
        color: cbtNewPrimary.withOpacity(0.4),
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(36),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                InkWell(
                  onTap: () => Get.back(),
                  borderRadius: BorderRadius.circular(30),
                  // child: Container(
                  //   padding: const EdgeInsets.all(8),
                  //   decoration: BoxDecoration(
                  //     color: Colors.white.withOpacity(0.2),
                  //     shape: BoxShape.circle,
                  //   ),
                    child: const Icon(Icons.arrow_back_ios_new_outlined, color: Colors.black, size: 20),

                ),
                Expanded(
                  child: Center(
                    child: RSText(
                      "Upcoming Exams",
                      style: TStyle.f18_B.styleWith(
                        color: Colors.black,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 36),
              ],
            ),
          ),
          const SizedBox(height: 20),


          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            width: double.infinity,
            height: 145,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                children: [

                  Positioned.fill(
                    child: Transform.scale(
                      scale: 1.15,
                      child: Image.asset(
                        "assets/Images/upcoming_exams.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                      ),
                    ),
                  ),

                  Positioned.fill(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.25),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(Icons.campaign_rounded, color: Colors.white, size: 16),
                                    ),
                                    const SizedBox(width: 8),
                                    const Expanded(
                                      child: Text(
                                        "Latest,\nExam Updates!",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w800,
                                          height: 1.2,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "Stay updated with upcoming SSC, Railway & more.",
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.95),
                                    fontSize: 10,
                                    height: 1.3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Expanded(flex: 2, child: SizedBox()),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: _buildStatPill(
                    icon: Icons.assignment_outlined,
                    title: "4 Active\nExams",
                    subtitle: "Upcoming tests",
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatPill(
                    icon: Icons.notifications_active_rounded,
                    title: "Live\nUpdates",
                    subtitle: "Update Feed",
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatPill({required IconData icon, required String title, required String subtitle}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
          ]
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration:  BoxDecoration(
              color: cbtNewPrimarySoft,
              shape: BoxShape.circle,
            ),
            child:  Icon(icon, color: cbtNewPrimary, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Color(0xFF1B1B1B), fontSize: 12, fontWeight: FontWeight.w800, height: 1.2),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 8),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoticeBox() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: cbtNewPrimarySoft.withOpacity(0.4), // Theme ke hisaab se light mint
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cbtNewPrimary.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: cbtNewPrimary,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.info_outline_rounded, color: Colors.white, size: 14),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RSText(
              "Exam dates shown here are expected.",
              style: TStyle.f12_M.styleWith(color: const Color(0xFF1E293B), fontWeight: FontWeight.w600),
            ),
          ),
          Icon(Icons.apps_rounded, color: cbtNewPrimary.withOpacity(0.5), size: 20),
        ],
      ),
    );
  }

  Widget _buildExamCard(Map<String, String> item) {
    IconData getDepartmentIcon(String dept) {
      String d = dept.toLowerCase();
      if (d.contains("railway")) return Icons.train_rounded;
      if (d.contains("police") || d.contains("upsc")) return Icons.local_police_rounded;
      if (d.contains("ssc")) return Icons.account_balance_rounded;
      if (d.contains("bank") || d.contains("ibps")) return Icons.account_balance_wallet_rounded;
      return Icons.business_center_rounded;
    }

    return Container(
      decoration: BoxDecoration(
        color: cbtNewPrimarySoft.withOpacity(0.4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: RSColor.cbtTeal.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Top Section
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo Placeholder
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: cbtNewPrimary.withOpacity(0.2),

                  ),
                  clipBehavior: Clip.hardEdge,
                  child: (item.containsKey("image") && item["image"]!.isNotEmpty)
                      ? Image.asset(item["image"]!, fit: BoxFit.cover)
                      : Icon(getDepartmentIcon(item["body"] ?? ""), color: Colors.white, size: 26),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RSText(
                        item["title"] ?? "",
                        style: TStyle.f16_B.styleWith(fontWeight: FontWeight.w800, color: const Color(0xFF111827)),
                      ),
                      const SizedBox(height: 2),
                      RSText(
                        item["subtitle"] ?? "",
                        maxLine: 1,
                        style: TStyle.f12_M.styleWith(color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                ),
                // Status Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white, // White background pops on soft mint
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: RSText(
                    item["status"] ?? "",
                    style: TStyle.f10_B.styleWith(color: cbtNewPrimary, fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ),

          // Dashed Separator
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _DashedLine(color: cbtNewPrimary.withOpacity(0.5)),
          ),

          // Details List Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                _buildDetailRow(icon: Icons.account_balance_rounded, label: "Conducted By", value: item["body"] ?? "-"),
                _buildDetailRow(icon: Icons.layers_rounded, label: "Stage", value: item["stage"] ?? "-"),
                _buildDetailRow(icon: Icons.calendar_today_rounded, label: "Exam Date", value: item["date"] ?? "-"),
                _buildDetailRow(icon: Icons.computer_rounded, label: "Mode", value: item["mode"] ?? "-"),
                _buildDetailRow(icon: Icons.school_rounded, label: "Eligibility", value: item["eligibility"] ?? "-"),
              ],
            ),
          ),

          // Dashed Separator
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _DashedLine(color: cbtNewPrimary.withOpacity(0.5)),
          ),

          // Bottom Buttons
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: cbtNewPrimary, // Primary Button
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RSText(
                          "View Details",
                          style: TStyle.f12_B.styleWith(color: Colors.white, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 10),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: cbtNewPrimary, width: 1.2),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.notifications_active_outlined, color: cbtNewPrimary, size: 14),
                        const SizedBox(width: 6),
                        RSText(
                          "Get Alert",
                          style: TStyle.f12_B.styleWith(color: cbtNewPrimary, fontWeight: FontWeight.w700),
                        ),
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
  }

  Widget _buildDetailRow({required IconData icon, required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: cbtNewPrimary), // Icon Color Updated
          const SizedBox(width: 10),
          SizedBox(
            width: 100,
            child: RSText(
              label,
              style: TStyle.f12_M.styleWith(color: Colors.grey.shade600, fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: RSText(
              value,
              style: TStyle.f12_B.styleWith(color: const Color(0xFF1B1B1B), fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Widget for Dashed Lines
class _DashedLine extends StatelessWidget {
  final Color color;
  const _DashedLine({required this.color});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final boxWidth = constraints.constrainWidth();
        const dashWidth = 4.0;
        const dashHeight = 1.5;
        final dashCount = (boxWidth / (2 * dashWidth)).floor();
        return Flex(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          direction: Axis.horizontal,
          children: List.generate(dashCount, (_) {
            return SizedBox(
              width: dashWidth,
              height: dashHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(color: color),
              ),
            );
          }),
        );
      },
    );
  }
}