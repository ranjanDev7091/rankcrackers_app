import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../constants/rs_c.dart';
import '../../../widget/rs_t_i_b.dart';
import '../../../widget/styles/rs_style.dart';

class UpcomingExamView extends StatelessWidget {
  const UpcomingExamView({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isWeb =
        MediaQuery.of(context).size.width > 900;
    final List<Map<String, String>> exams = [
      {
        "title": "SSC CGL 2026",
        "subtitle": "Combined Graduate Level examination for central posts",
        "body": "Staff Selection Commission",
        "stage": "Tier 1",
        "date": "Expected: March 2026",
        "mode": "Online CBT",
        "eligibility": "Graduate Pass",
        "status": "Upcoming",
      },
      {
        "title": "UPSC Civil Services 2026",
        "subtitle": "Preliminary examination for IAS, IPS and allied services",
        "body": "Union Public Service Commission",
        "stage": "Prelims",
        "date": "Expected: June 2026",
        "mode": "Offline / OMR",
        "eligibility": "Graduate Pass",
        "status": "Important",
      },
      {
        "title": "RRB NTPC 2026",
        "subtitle": "Railway recruitment for graduate and undergraduate posts",
        "body": "Railway Recruitment Board",
        "stage": "Notification Soon",
        "date": "Expected: 2026",
        "mode": "Online CBT",
        "eligibility": "12th / Graduate",
        "status": "Expected",
      },
      {
        "title": "IBPS PO 2026",
        "subtitle": "Probationary Officer recruitment for public sector banks",
        "body": "Institute of Banking Personnel Selection",
        "stage": "Pre Exam",
        "date": "Likely: October 2026",
        "mode": "Online",
        "eligibility": "Graduate Pass",
        "status": "Upcoming",
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF4F7F9),
      appBar: AppBar(
        backgroundColor: RSColor.cbtTeal,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: InkWell(
          onTap: () => Get.back(),
          child: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        title: RSText(
          "Upcoming Exams",
          style: TStyle.f16_B.styleWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isWeb ? 22 : 0,
            ),
            child: _buildTopHeader(exams.length),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                isWeb ? 30 : 14,
                12,
                isWeb ? 30 : 14,
                18,
              ),
              child: Column(
                children: [
                  _buildNoticeBox(),
                  const SizedBox(height: 14),

                  isWeb
                      ? GridView.builder(
                    shrinkWrap: true,
                    physics:
                    const NeverScrollableScrollPhysics(),
                    itemCount: exams.length,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 18,
                      mainAxisSpacing: 18,
                      childAspectRatio: 1.45,
                    ),
                    itemBuilder: (context, index) {
                      return _buildExamCard(
                        exams[index],
                        index,
                      );
                    },
                  )
                      : Column(
                    children: List.generate(
                      exams.length,
                          (index) => Padding(
                        padding:
                        const EdgeInsets.only(bottom: 14),
                        child: _buildExamCard(
                          exams[index],
                          index,
                        ),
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

  Widget _buildTopHeader(int totalExams) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: RSColor.cbtTeal
        ),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.12),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: Colors.white.withOpacity(0.12),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    height: 54,
                    width: 54,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.16),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.event_note_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RSText(
                          "Latest Exam Updates",
                          style: TStyle.f16_B.styleWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        RSText(
                          "Stay updated with upcoming SSC, UPSC, Railway, Banking and other important exams.",
                          style: TStyle.f12_M.styleWith(
                            color: Colors.white.withOpacity(0.90),
      
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildMiniInfoCard(
                    title: "$totalExams",
                    subtitle: "Exam Alerts",
                    icon: Icons.assignment_outlined,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildMiniInfoCard(
                    title: "Live",
                    subtitle: "Update Feed",
                    icon: Icons.notifications_active_outlined,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniInfoCard({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.14),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.10),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RSText(
                  title,
                  style: TStyle.f16_B.styleWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                RSText(
                  subtitle,
                  style: TStyle.f10_M.styleWith(
                    color: Colors.white.withOpacity(0.90),
                  ),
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
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xffEEF7FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xffC9E3FF),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline_rounded,
            color: Color(0xff1565C0),
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RSText(
              "Exam dates shown here are expected schedules. Official notification, admit card and final exam calendar should always be checked once released.",
              style: TStyle.f12_M.styleWith(
                color: const Color(0xff0D3B66),

              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExamCard(Map<String, String> item, int index) {
    return Container(
      constraints: BoxConstraints(
        minHeight: Get.width > 900 ? 420 : 0,
      ),

      decoration: BoxDecoration(

        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: RSColor.cbtTeal.withOpacity(0.08),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.045),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
            decoration: BoxDecoration(
              color: RSColor.cbtTeal.withOpacity(0.06),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 52,
                  width: 52,
                  decoration: BoxDecoration(
                    color: RSColor.cbtTeal.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(
                    index.isEven
                        ? Icons.menu_book_rounded
                        : Icons.fact_check_outlined,
                    color: RSColor.cbtTeal,
                    size: 27,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RSText(
                        item["title"] ?? "",
                        style: TStyle.f16_B.styleWith(
                          fontWeight: FontWeight.w700,
                          color: const Color(0xff101828),

                        ),
                      ),
                      const SizedBox(height: 6),
                      RSText(
                        item["subtitle"] ?? "",
                        style: TStyle.f12_M.styleWith(
                          color: Colors.black.withOpacity(0.65),

                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _buildStatusBadge(item["status"] ?? "Upcoming"),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            child: Column(
              children: [
                _buildDetailRow(
                  icon: Icons.account_balance_outlined,
                  label: "Conducted By",
                  value: item["body"] ?? "-",
                ),
                _buildDetailRow(
                  icon: Icons.layers_outlined,
                  label: "Stage",
                  value: item["stage"] ?? "-",
                ),
                _buildDetailRow(
                  icon: Icons.calendar_month_outlined,
                  label: "Exam Date",
                  value: item["date"] ?? "-",
                ),
                _buildDetailRow(
                  icon: Icons.computer_outlined,
                  label: "Mode",
                  value: item["mode"] ?? "-",
                ),
                _buildDetailRow(
                  icon: Icons.school_outlined,
                  label: "Eligibility",
                  value: item["eligibility"] ?? "-",
                  isLast: true,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: RSColor.cbtTeal,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: RSText(
                        "View Details",
                        style: TStyle.f14_B.styleWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xffF4F7FA),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xffD9E2EC),
                      ),
                    ),
                    child: Center(
                      child: RSText(
                        "Get Alert",
                        style: TStyle.f14_B.styleWith(
                          color: const Color(0xff344054),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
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

  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color borderColor;
    Color textColor;

    if (status.toLowerCase() == "important") {
      bgColor = const Color(0xffFFF4E5);
      borderColor = const Color(0xffFFD8A8);
      textColor = const Color(0xffB54708);
    } else if (status.toLowerCase() == "expected") {
      bgColor = const Color(0xffEEF4FF);
      borderColor = const Color(0xffC7D7FE);
      textColor = const Color(0xff3538CD);
    } else {
      bgColor = const Color(0xffECFDF3);
      borderColor = const Color(0xffABEFC6);
      textColor = const Color(0xff067647);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: borderColor),
      ),
      child: RSText(
        status,
        style: TStyle.f10_B.styleWith(
          color: textColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    bool isLast = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
          bottom: BorderSide(
            color: Colors.black.withOpacity(0.05),
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 18,
            color: RSColor.cbtTeal,
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 95,
            child: RSText(
              label,
              style: TStyle.f12_M.styleWith(
                color: Colors.black.withOpacity(0.60),
              ),
            ),
          ),
          Expanded(
            child: RSText(
              value,
              style: TStyle.f12_B.styleWith(
                color: const Color(0xff111827),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}