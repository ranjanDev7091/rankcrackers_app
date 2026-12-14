import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_route/app_pages.dart';
import '../../../../constants/rs_c.dart';
import '../../../../widget/rs_t_i_b.dart';
import '../../../../widget/styles/rs_style.dart';
import 'olympiad_registered_details_controller.dart';

class OlympiadRegisteredDetailsView extends GetView<OlympiadRegisteredDetailsController> {
  const OlympiadRegisteredDetailsView({super.key});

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
          "Olympiad Details",
          style: PjsStyle.f16_B.styleWith(
            fontWeight: FontWeight.w700,
            color: RSColor.cbtBlack,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Top Banner Card with Image & Upcoming Tag
            _buildTopBannerCard(),
            const SizedBox(height: 16),

            // 2. Date & Time Quick Cards
            Row(
              children: [
                Expanded(child: _dateOrTimeCard(Icons.calendar_today_outlined, "DATE", "12 Sep 2026")),
                const SizedBox(width: 12),
                Expanded(child: _dateOrTimeCard(Icons.access_time_rounded, "TIME", "10:00 AM")),
              ],
            ),
            const SizedBox(height: 16),

            // 3. Exam Information Container
            _buildExamInfoContainer(),
            const SizedBox(height: 16),

            // 4. What You'll Be Tested On (Chips)
            _buildTestedOnSection(),
            const SizedBox(height: 16),

            // 5. Participation Progress Bar
            _buildParticipationProgress(),
            const SizedBox(height: 16),

            // 6. Before You Start Rules
            _buildBeforeYouStartCard(),
            const SizedBox(height: 16),

            // 7. Eligibility Box
            _buildEligibilityCard(),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomStatusBar(),
    );
  }

  // 1. Top Banner Card
  Widget _buildTopBannerCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.asset(
                  'assets/Images/student.png',
                  height:190,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 160,
                      color: const Color(0xff004D40).withOpacity(0.2),
                      alignment: Alignment.center,
                      child: RSText("Banner Image Here", style: PjsStyle.f14_B.styleWith(color: const Color(0xff004D40))),
                    );
                  },
                ),
              ),
              Positioned(
                top: 12, right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: RSText("UPCOMING", style: PjsStyle.f10_M.styleWith(color: Colors.black, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RSText("SCIENCE OLYMPIAD", style: PjsStyle.f10_M.styleWith(color: RSColor.cbtTeal, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                RSText("Science Olympiad 2026", style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                RSText("For Class 6 Students", style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade600)),
              ],
            ),
          )
        ],
      ),
    );
  }

  // Date / Time mini cards
  Widget _dateOrTimeCard(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: RSColor.cbtTeal.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: RSColor.cbtTeal, size: 20),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RSText(label, style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500)),
              const SizedBox(height: 2),
              RSText(value, style: PjsStyle.f12_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  // 3. Exam Information Container
  Widget _buildExamInfoContainer() {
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
          RSText("Exam Information", style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _infoItem(Icons.list_alt_rounded, "Questions", "20")),
              Expanded(child: _infoItem(Icons.access_time_rounded, "Duration", "30 Min")),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: _infoItem(Icons.science_outlined, "Subject", "Science")),
              Expanded(child: _infoItem(Icons.school_outlined, "Class", "6")),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(color: Colors.grey, thickness: 0.2),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RSText("Registration ID:", style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade600)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Obx(() => RSText(
                  controller.registrationId.value,
                  style: PjsStyle.f12_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold),
                )),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoItem(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey.shade600),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RSText(title, style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500)),
            RSText(value, style: PjsStyle.f12_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }

  // 4. What You'll Be Tested On
  Widget _buildTestedOnSection() {
    final List<String> topics = ["Living Organisms", "Plants & Animals", "Matter", "Light & Shadows", "Basic Science"];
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
          RSText("What You'll Be Tested On", style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: topics.map((topic) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xffE0F2F1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: RSText(topic, style: PjsStyle.f10_M.styleWith(color: const Color(0xff00695C), fontWeight: FontWeight.bold)),
            )).toList(),
          ),
        ],
      ),
    );
  }

  // 5. Participation Progress
  Widget _buildParticipationProgress() {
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
              RSText("72%", style: PjsStyle.f12_B.styleWith(color: RSColor.cbtTeal)),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: 0.72,
              backgroundColor: Colors.grey.shade200,
              color: RSColor.cbtTeal,
              minHeight: 6,
            ),
          )
        ],
      ),
    );
  }

  // 6. Before You Start Rules
  Widget _buildBeforeYouStartCard() {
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
          RSText("Before You Start", style: PjsStyle.f16_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _ruleItem("Make sure you have a stable internet connection."),
          const SizedBox(height: 10),
          _ruleItem("Complete the test within the allotted time."),
          const SizedBox(height: 10),
          _ruleItem("Once submitted, answers cannot be changed."),
          const SizedBox(height: 10),
          _ruleItem("Do not close the app during the test."),
          const SizedBox(height: 10),
          _ruleItem("Keep your camera enabled throughout the test. Proctored live stream will be active."),
        ],
      ),
    );
  }

  Widget _ruleItem(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.check_circle_outline, color: RSColor.cbtTeal, size: 18),
        const SizedBox(width: 10),
        Expanded(child: RSText(text, style: PjsStyle.f12_M.styleWith(color: Colors.grey.shade700))),
      ],
    );
  }

  // 7. Eligibility Card
  Widget _buildEligibilityCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: const Color(0xff00363A), shape: BoxShape.circle),
            child: const Icon(Icons.verified_outlined, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RSText("ELIGIBILITY", style: PjsStyle.f10_M.styleWith(color: Colors.grey.shade500, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              RSText("Eligible for: Class 6 Students", style: PjsStyle.f12_B.styleWith(color: const Color(0xff123B44), fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  // Bottom Status Bar
  Widget _buildBottomStatusBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -4))],
      ),
      child: SafeArea(
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xffE0F2F1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(height: 8, width: 8, decoration: BoxDecoration(color: RSColor.cbtTeal, shape: BoxShape.circle)),
              const SizedBox(width: 8),
              InkWell(
                onTap: (){
                  Get.toNamed(Routes.OLYMPIAD);
                },
                  child: RSText("PARTICIPATION OPEN", style: PjsStyle.f12_B.styleWith(color: const Color(0xff00695C), fontWeight: FontWeight.bold))),
            ],
          ),
        ),
      ),
    );
  }
}