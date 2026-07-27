import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../constants/rs_c.dart';
import '../../../widget/rs_t_i_b.dart';
import '../../../widget/styles/rs_style.dart';

class UpcomingVacancyView extends StatelessWidget {
  const UpcomingVacancyView({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isWeb =
        MediaQuery.of(context).size.width > 900;

    final List<Map<String, String>> vacancies = [
      {
        "title": "SSC CGL Vacancy 2026",
        "subtitle": "Combined Graduate Level examination expected soon",
        "posts": "5000+ Posts",
        "status": "Upcoming",
        "date": "Expected: May - June 2026",
        "qualification": "Graduate Pass",
        "age": "18 - 32 Years",
        "department": "Staff Selection Commission",
      },
      {
        "title": "Railway Group D Vacancy 2026",
        "subtitle": "Large scale recruitment notification may release",
        "posts": "10000+ Posts",
        "status": "Upcoming",
        "date": "Expected: Mid 2026",
        "qualification": "10th / ITI Pass",
        "age": "18 - 33 Years",
        "department": "Indian Railways",
      },
      {
        "title": "IBPS / SBI Banking Vacancy 2026",
        "subtitle": "PO and Clerk vacancies expected this cycle",
        "posts": "3000+ Posts",
        "status": "Expected",
        "date": "Expected: July - August 2026",
        "qualification": "Graduate Pass",
        "age": "20 - 30 Years",
        "department": "Banking Sector",
      },
      {
        "title": "Bihar Police Vacancy 2026",
        "subtitle": "Constable and SI recruitment likely to open",
        "posts": "8000+ Posts",
        "status": "Upcoming",
        "date": "Expected: 2026",
        "qualification": "12th / Graduate",
        "age": "18 - 37 Years",
        "department": "CSBC Bihar",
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
          "Upcoming Vacancy",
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
            child: _buildTopHeader(vacancies.length),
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
                    itemCount: vacancies.length,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 18,
                      mainAxisSpacing: 18,
                      childAspectRatio: 1.45,
                    ),
                    itemBuilder: (context, index) {
                      return _buildVacancyCard(
                        vacancies[index],
                        index,
                      );
                    },
                  )
                      : Column(
                    children: List.generate(
                      vacancies.length,
                          (index) => Padding(
                        padding:
                        const EdgeInsets.only(bottom: 14),
                        child: _buildVacancyCard(
                          vacancies[index],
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

  Widget _buildTopHeader(int totalVacancies) {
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
                      Icons.campaign_outlined,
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
                          "Latest Upcoming Jobs",
                          style: TStyle.f16_B.styleWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        RSText(
                          "Get expected vacancy updates for SSC, Railway, Bank, Bihar Police and more.",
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
                    title: "$totalVacancies",
                    subtitle: "Active Updates",
                    icon: Icons.work_outline_rounded,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildMiniInfoCard(
                    title: "Daily",
                    subtitle: "Fresh Alerts",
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
        color: const Color(0xffFFF8E7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xffF4D58D),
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
            color: Color(0xffC58B00),
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RSText(
              "Note: All vacancies shown here are expected / upcoming notifications. Final post details, eligibility, and dates will be confirmed after official notification release.",
              style: TStyle.f12_M.styleWith(
                color: const Color(0xff5F4A00),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVacancyCard(Map<String, String> item, int index) {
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
                        ? Icons.apartment_rounded
                        : Icons.workspace_premium_outlined,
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
                  icon: Icons.business_center_outlined,
                  label: "Department",
                  value: item["department"] ?? "-",
                ),
                _buildDetailRow(
                  icon: Icons.groups_rounded,
                  label: "Total Posts",
                  value: item["posts"] ?? "-",
                ),
                _buildDetailRow(
                  icon: Icons.calendar_month_outlined,
                  label: "Expected Date",
                  value: item["date"] ?? "-",
                ),
                _buildDetailRow(
                  icon: Icons.school_outlined,
                  label: "Qualification",
                  value: item["qualification"] ?? "-",
                ),
                _buildDetailRow(
                  icon: Icons.person_outline_rounded,
                  label: "Age Limit",
                  value: item["age"] ?? "-",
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xffECFDF3),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: const Color(0xffABEFC6),
        ),
      ),
      child: RSText(
        status,
        style: TStyle.f10_B.styleWith(
          color: const Color(0xff067647),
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