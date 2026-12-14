// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../constants/rs_c.dart';
// import '../../../widget/rs_t_i_b.dart';
// import '../../../widget/styles/rs_style.dart';
//
// class UpcomingVacancyView extends StatelessWidget {
//   const UpcomingVacancyView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isWeb =
//         MediaQuery.of(context).size.width > 900;
//
//     final List<Map<String, String>> vacancies = [
//       {
//         "title": "SSC CGL Vacancy 2026",
//         "subtitle": "Combined Graduate Level examination expected soon",
//         "posts": "5000+ Posts",
//         "status": "Upcoming",
//         "date": "Expected: May - June 2026",
//         "qualification": "Graduate Pass",
//         "age": "18 - 32 Years",
//         "department": "Staff Selection Commission",
//       },
//       {
//         "title": "Railway Group D Vacancy 2026",
//         "subtitle": "Large scale recruitment notification may release",
//         "posts": "10000+ Posts",
//         "status": "Upcoming",
//         "date": "Expected: Mid 2026",
//         "qualification": "10th / ITI Pass",
//         "age": "18 - 33 Years",
//         "department": "Indian Railways",
//       },
//       {
//         "title": "IBPS / SBI Banking Vacancy 2026",
//         "subtitle": "PO and Clerk vacancies expected this cycle",
//         "posts": "3000+ Posts",
//         "status": "Expected",
//         "date": "Expected: July - August 2026",
//         "qualification": "Graduate Pass",
//         "age": "20 - 30 Years",
//         "department": "Banking Sector",
//       },
//       {
//         "title": "Bihar Police Vacancy 2026",
//         "subtitle": "Constable and SI recruitment likely to open",
//         "posts": "8000+ Posts",
//         "status": "Upcoming",
//         "date": "Expected: 2026",
//         "qualification": "12th / Graduate",
//         "age": "18 - 37 Years",
//         "department": "CSBC Bihar",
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
//           "Upcoming Vacancy",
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
//             child: _buildTopHeader(vacancies.length),
//           ),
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
//                     itemCount: vacancies.length,
//                     gridDelegate:
//                     const SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 2,
//                       crossAxisSpacing: 18,
//                       mainAxisSpacing: 18,
//                       childAspectRatio: 1.45,
//                     ),
//                     itemBuilder: (context, index) {
//                       return _buildVacancyCard(
//                         vacancies[index],
//                         index,
//                       );
//                     },
//                   )
//                       : Column(
//                     children: List.generate(
//                       vacancies.length,
//                           (index) => Padding(
//                         padding:
//                         const EdgeInsets.only(bottom: 14),
//                         child: _buildVacancyCard(
//                           vacancies[index],
//                           index,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTopHeader(int totalVacancies) {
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
//                       Icons.campaign_outlined,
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
//                           "Latest Upcoming Jobs",
//                           style: TStyle.f16_B.styleWith(
//                             color: Colors.white,
//                             fontWeight: FontWeight.w700,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         RSText(
//                           "Get expected vacancy updates for SSC, Railway, Bank, Bihar Police and more.",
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
//                     title: "$totalVacancies",
//                     subtitle: "Active Updates",
//                     icon: Icons.work_outline_rounded,
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: _buildMiniInfoCard(
//                     title: "Daily",
//                     subtitle: "Fresh Alerts",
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
//         color: const Color(0xffFFF8E7),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(
//           color: const Color(0xffF4D58D),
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
//             color: Color(0xffC58B00),
//             size: 22,
//           ),
//           const SizedBox(width: 10),
//           Expanded(
//             child: RSText(
//               "Note: All vacancies shown here are expected / upcoming notifications. Final post details, eligibility, and dates will be confirmed after official notification release.",
//               style: TStyle.f12_M.styleWith(
//                 color: const Color(0xff5F4A00),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildVacancyCard(Map<String, String> item, int index) {
//     return Container(
//       constraints: BoxConstraints(
//         minHeight: Get.width > 900 ? 420 : 0,
//       ),
//       decoration: BoxDecoration(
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
//                         ? Icons.apartment_rounded
//                         : Icons.workspace_premium_outlined,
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
//
//           Padding(
//             padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
//             child: Column(
//               children: [
//                 _buildDetailRow(
//                   icon: Icons.business_center_outlined,
//                   label: "Department",
//                   value: item["department"] ?? "-",
//                 ),
//                 _buildDetailRow(
//                   icon: Icons.groups_rounded,
//                   label: "Total Posts",
//                   value: item["posts"] ?? "-",
//                 ),
//                 _buildDetailRow(
//                   icon: Icons.calendar_month_outlined,
//                   label: "Expected Date",
//                   value: item["date"] ?? "-",
//                 ),
//                 _buildDetailRow(
//                   icon: Icons.school_outlined,
//                   label: "Qualification",
//                   value: item["qualification"] ?? "-",
//                 ),
//                 _buildDetailRow(
//                   icon: Icons.person_outline_rounded,
//                   label: "Age Limit",
//                   value: item["age"] ?? "-",
//                   isLast: true,
//                 ),
//               ],
//             ),
//           ),
//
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
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: const Color(0xffECFDF3),
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(
//           color: const Color(0xffABEFC6),
//         ),
//       ),
//       child: RSText(
//         status,
//         style: TStyle.f10_B.styleWith(
//           color: const Color(0xff067647),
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

class UpcomingVacancyView extends StatelessWidget {
  const UpcomingVacancyView({super.key});

  static const Color cbtNewPrimary = Color(0xFF42C597);
  static const Color cbtNewPrimarySoft = Color(0xFFD0FAED);

  @override
  Widget build(BuildContext context) {
    final bool isWeb = MediaQuery.of(context).size.width > 900;

    final List<Map<String, String>> vacancies = [
      {
        "title": "Bihar Police",
        "subtitle": "Constable and SI",
        "posts": "8000+ Posts",
        "status": "UPCOMING",
        "date": "Expected: 2026",
        "qualification": "12th / Graduate",
        "age": "18 - 37 Years",
        "department": "CSBC Bihar",
        "image": "assets/Icons/bihar_police.png",
      },
      {
        "title": "SSC CGL Vacancy",
        "subtitle": "Combined Graduate Level",
        "posts": "5000+ Posts",
        "status": "EXPECTED",
        "date": "Expected: May - June 2026",
        "qualification": "Graduate Pass",
        "age": "18 - 32 Years",
        "department": "SSC",
        "image": "assets/Icons/ssc.png",
      },
      {
        "title": "Railway Group D",
        "subtitle": "Large scale recruitment",
        "posts": "10000+ Posts",
        "status": "UPCOMING",
        "date": "Expected: Mid 2026",
        "qualification": "10th / ITI Pass",
        "age": "18 - 33 Years",
        "department": "Indian Railways",
        "image": "assets/Icons/railway.png",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white, // Clean white background for overall page
      body: Column(
        children: [
          // --- TOP CURVED HEADER (Using Primary Color) ---
          _buildCurvedHeader(context),

          // --- SCROLLABLE BODY ---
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
                  // Action Buttons (View All Vacancies & Get Alert)
                  Row(
                    children: [
                      Expanded(
                        child: _actionButton(
                          title: "View All\nVacancies",
                          icon: Icons.arrow_forward_ios_rounded,
                          isPrimary: true,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _actionButton(
                          title: "Get Alert",
                          icon: Icons.notifications_active_outlined,
                          isPrimary: false,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Section Title
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 18,
                            width: 4,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(width: 8),
                          RSText(
                            "Latest Upcoming Jobs",
                            style: TStyle.f16_B.styleWith(
                              fontWeight: FontWeight.w800,
                              color: const Color(0xff1B1B1B),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          RSText(
                            "View All",
                            style: TStyle.f12_B.styleWith(color: Colors.grey.shade600),
                          ),
                          Icon(Icons.arrow_forward_ios_rounded, size: 12, color: Colors.grey.shade600),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Notice Box (Yellow)
                  _buildNoticeBox(),
                  const SizedBox(height: 16),

                  // Vacancy List
                  isWeb
                      ? GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: vacancies.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 18,
                      mainAxisSpacing: 18,
                      childAspectRatio: 1.45,
                    ),
                    itemBuilder: (context, index) {
                      return _buildVacancyCard(vacancies[index]);
                    },
                  )
                      : Column(
                    children: List.generate(
                      vacancies.length,
                          (index) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _buildVacancyCard(vacancies[index]),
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

  // ==============================================
  // UI COMPONENTS (ORIGINAL LAYOUT + PROJECT COLORS)
  // ==============================================

  Widget _buildCurvedHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 10,
        bottom: 24,
      ),
      decoration:  BoxDecoration(
        color: cbtNewPrimary.withOpacity(0.4),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(36),
        ),
      ),
      child: Column(
        children: [
          // Custom App Bar Row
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
                      "Upcoming Vacancy",
                      style: TStyle.f18_B.styleWith(
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 36), // Alignment balance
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
                    icon: Icons.work_outline_rounded,
                    title: "4 Active\nUpdates",
                    subtitle: "Live job openings",
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatPill(
                    icon: Icons.notifications_active_rounded,
                    title: "Daily\nFresh Alerts",
                    subtitle: "Get notified daily",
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
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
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

  Widget _actionButton({required String title, required IconData icon, required bool isPrimary}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: isPrimary ? cbtNewPrimary : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cbtNewPrimary, width: 1.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (!isPrimary) ...[
             Icon(icon, color: cbtNewPrimary, size: 16),
            const SizedBox(width: 6),
          ],
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isPrimary ? Colors.white : cbtNewPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              height: 1.2,
            ),
          ),
          if (isPrimary) ...[
            const SizedBox(width: 6),
             Icon(icon, color: Colors.white, size: 12),
          ],
        ],
      ),
    );
  }

  Widget _buildNoticeBox() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFBE096)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle_outline_rounded, color: Color(0xFFD9A028), size: 16),
          const SizedBox(width: 8),
          RSText(
            "All vacancies shown here are expected.",
            style: TStyle.f12_M.styleWith(color: const Color(0xFF6B5313), fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildVacancyCard(Map<String, String> item) {
    // Smart Icon Logic based on Department name
    IconData getDepartmentIcon(String dept) {
      String d = dept.toLowerCase();
      if (d.contains("railway")) return Icons.train_rounded;
      if (d.contains("police")) return Icons.local_police_rounded;
      if (d.contains("ssc")) return Icons.account_balance_rounded;
      if (d.contains("bank")) return Icons.account_balance_wallet_rounded;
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
                // Logo or Icon Placeholder
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: cbtNewPrimary.withOpacity(0.2),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: (item.containsKey("image") && item["image"]!.isNotEmpty)
                      ? Image.asset(item["image"]!, fit: BoxFit.cover) // Original Image load karega
                      : Icon(getDepartmentIcon(item["department"] ?? ""), color: RSColor.cbtTeal, size: 26), // Smart Icon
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
                        style: TStyle.f12_M.styleWith(color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
                // Status Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xffEAF5F6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: RSText(
                    item["status"] ?? "",
                    style: TStyle.f10_B.styleWith(color: RSColor.cbtTeal, fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ),

          // Details List Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                _buildDetailRow(icon: Icons.account_balance_rounded, label: "Department", value: item["department"] ?? "-"),
                _buildDetailRow(icon: Icons.groups_rounded, label: "Total Posts", value: item["posts"] ?? "-"),
                _buildDetailRow(icon: Icons.calendar_today_rounded, label: "Expected Date", value: item["date"] ?? "-"),
                _buildDetailRow(icon: Icons.school_rounded, label: "Qualification", value: item["qualification"] ?? "-"),
                _buildDetailRow(icon: Icons.person_outline_rounded, label: "Age Limit", value: item["age"] ?? "-"),
              ],
            ),
          ),

          // Bottom Buttons
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      gradient:  LinearGradient(colors: [ RSColor.cbtTeal,  RSColor.cbtGreenAccent]),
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
                      border: Border.all(color: RSColor.cbtTeal, width: 1.2),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.notifications_active_outlined, color: RSColor.cbtTeal, size: 14),
                        const SizedBox(width: 6),
                        RSText(
                          "Get Alert",
                          style: TStyle.f12_B.styleWith(color: RSColor.cbtTeal, fontWeight: FontWeight.w700),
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
          Icon(icon, size: 16, color: cbtNewPrimary), // Project Color Icon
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