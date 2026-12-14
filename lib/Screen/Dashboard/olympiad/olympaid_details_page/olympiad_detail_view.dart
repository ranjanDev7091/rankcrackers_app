import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_route/app_pages.dart';
import '../../../../constants/rs_c.dart';
import '../../../../widget/rs_t_i_b.dart';
import '../../../../widget/styles/rs_style.dart';
import 'olympiad_detail_controller.dart';

class OlympiadDetailView extends GetView<OlympiadDetailController> {
  const OlympiadDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FBFA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: Colors.black.withOpacity(0.05),
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: InkWell(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios_new_rounded, size: 20, color: RSColor.cbtBlack),
        ),
        title: RSText(
          "Science Olympiad",
          style: PjsStyle.f16_B.styleWith(
            fontWeight: FontWeight.w700,
            color: RSColor.cbtBlack,
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: Color(0xff004D40)));
        }
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeroBanner(),
              const SizedBox(height: 12),

              _buildRegistrationStatus(),
              const SizedBox(height: 24),

              _sectionTitle("Test Information"),
              const SizedBox(height: 12),
              _buildTestInfoGrid(),
              const SizedBox(height: 16),
              _buildParticipationStats(),
              const SizedBox(height: 24),

              _buildTestSchedule(),
              const SizedBox(height: 24),

              _sectionTitle("What You'll Get"),
              const SizedBox(height: 12),
              _buildBenefitsList(),
              const SizedBox(height: 24),

              _sectionTitle("Before You Start"),
              const SizedBox(height: 12),
              _buildRulesList(),

              const SizedBox(height: 30),
            ],
          ),
        );
      }),
      bottomNavigationBar: _buildBottomButton(),
    );
  }

  Widget _sectionTitle(String title) {
    return RSText(
      title,
      style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold),
    );
  }

  // 1. EXACT FIGMA DESIGN HERO BANNER (Left Text + Right Books Image)
  Widget _buildHeroBanner() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xff00363A), Color(0xff00796B)], // Figma wala teal gradient
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Stack(
        children: [
          // Content Layout
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 120, 16), // Right side image ke liye space chhoda hai
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: RSText(
                      "SCIENCE OLYMPIAD",
                      style: PjsStyle.f10_M.styleWith(color: Colors.white, fontWeight: FontWeight.bold)
                  ),
                ),
                const SizedBox(height: 10),
                RSText(
                    "Science Olympiad",
                    style: PjsStyle.f18_B.styleWith(color: Colors.white, fontWeight: FontWeight.bold)
                ),
                const SizedBox(height: 4),
                RSText(
                    "Class 6",
                    style: PjsStyle.f12_M.styleWith(color: Colors.white.withOpacity(0.9))
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Icon(Icons.emoji_events, color: Colors.amber, size: 14),
                    const SizedBox(width: 6),
                    Expanded(
                      child: RSText(
                          "Challenge • Learn • Achieve",
                          style: PjsStyle.f10_M.styleWith(color: Colors.white)
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),

          Positioned(
            right: 0,
            bottom: 0,
            top: 0,
            child: ClipRRect(
              borderRadius: const BorderRadius.horizontal(right: Radius.circular(16)),
              child: Image.asset(
                'assets/Images/book_hand.png',
                width: 130,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 110,
                    alignment: Alignment.center,
                    child: const Icon(Icons.menu_book_rounded, color: Colors.white54, size: 40),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRegistrationStatus() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xffE0F2F1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(height: 8, width: 8, decoration: const BoxDecoration(color: Color(0xff00695C), shape: BoxShape.circle)),
              const SizedBox(width: 8),
              RSText("Registration Open", style: PjsStyle.f12_B.styleWith(color: const Color(0xff00695C))),
            ],
          ),
          RSText("15 Sep 2026", style: PjsStyle.f12_B.styleWith(color: const Color(0xff00695C))),
        ],
      ),
    );
  }

  Widget _buildTestInfoGrid() {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.5,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _infoCard(Icons.description_outlined, "20", "Questions"),
        _infoCard(Icons.access_time, "20 Min", "Duration"),
        _infoCard(Icons.emoji_events_outlined, "20", "Total Marks"),
        _infoCard(Icons.calendar_today_outlined, "15 Sep", "Test Date"),
      ],
    );
  }

  Widget _infoCard(IconData icon, String value, String title) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: const Color(0xff455A64), size: 24),
          const SizedBox(height: 8),
          RSText(value, style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
          RSText(title, style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade600)),
        ],
      ),
    );
  }

  Widget _buildParticipationStats() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
                child: const Icon(Icons.people_outline, color: Color(0xff455A64), size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RSText("1,800 students are participating", style: PjsStyle.f12_B.styleWith(color: const Color(0xff123B44))),
                    const SizedBox(height: 2),
                    RSText("2,500 spots available", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500)),
                  ],
                ),
              ),
              RSText("72%", style: PjsStyle.f12_B.styleWith(color: const Color(0xff00897B))),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: 0.72,
              backgroundColor: Colors.grey.shade200,
              color: const Color(0xff00897B),
              minHeight: 6,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTestSchedule() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RSText("Test Schedule", style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.calendar_month_outlined, color: Color(0xff004D40), size: 18),
              const SizedBox(width: 8),
              RSText("15 September 2026", style: PjsStyle.f12_B.styleWith(color: const Color(0xff123B44))),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RSText("Start Time", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade600)),
                      const SizedBox(height: 4),
                      RSText("10:00 AM", style: PjsStyle.f14_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                Container(height: 30, width: 1, color: Colors.grey.shade300),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RSText("End Time", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade600)),
                      const SizedBox(height: 4),
                      RSText("10:00 PM", style: PjsStyle.f14_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildBenefitsList() {
    return Column(
      children: [
        _benefitItem(Icons.emoji_events_outlined, "Performance Rank", Colors.amber.shade100, Colors.amber.shade800),
        const SizedBox(height: 12),
        _benefitItem(Icons.workspace_premium_outlined, "Participation Certificate", const Color(0xffE0F2F1), const Color(0xff00695C)),
        const SizedBox(height: 12),
        _benefitItem(Icons.analytics_outlined, "Detailed Result", Colors.blueGrey.shade100, Colors.blueGrey.shade800),
      ],
    );
  }

  Widget _benefitItem(IconData icon, String title, Color bgColor, Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 16),
          RSText(title, style: PjsStyle.f14_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildRulesList() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          _ruleItem("Make sure your internet connection is stable"),
          const SizedBox(height: 12),
          _ruleItem("Complete the test within the given time"),
          const SizedBox(height: 12),
          _ruleItem("The test cannot be paused once started"),
        ],
      ),
    );
  }

  Widget _ruleItem(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.check_circle, color: Color(0xff00897B), size: 18),
        const SizedBox(width: 12),
        Expanded(child: RSText(text, style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade700))),
      ],
    );
  }

  Widget _buildBottomButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -4))],
      ),
      child: SafeArea(
        child: InkWell(
          onTap: () {
            Get.toNamed(Routes.OLYMPIAD_PARTICIPATION);
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 50,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xff004D40),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RSText("Participate Now", style: PjsStyle.f14_B.styleWith(color: Colors.white, fontWeight: FontWeight.bold)),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}